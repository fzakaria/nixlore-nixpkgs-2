From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: addCheckDesc: init
Date: Thu, 31 Mar 2022 09:06:46 +0000
Message-ID: <166336.c1084298658@nixpkgs.nixlore.dev>
In-Reply-To: <166336@nixpkgs.nixlore.dev>
References: <166336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166336#issuecomment-1084298658
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will there be an ascending check too? ;)

I think it'd be better to switch to named arguments, similar to `submoduleWith`:

    addCheckWith { description = "..."; check = .....; type = .....; }

Isn't it generally better to replace the whole type description? For instance "non-empty string" is better than "string with check: is not empty".
