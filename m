From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: pass specialArgs to modules
Date: Thu, 06 May 2021 23:54:42 +0000
Message-ID: <121870.c833953981@nixpkgs.nixlore.dev>
In-Reply-To: <121870@nixpkgs.nixlore.dev>
References: <121870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121870#issuecomment-833953981
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> still have to pass `specialArgs` to the submodule.

You're right! I was trying to think of a nicer way to capture what's going on in that code, but indeed you'd need to pass it to `submoduleWith`, so it's an orthogonal issue.

> Wouldn't this change still be necessary even if its a submodule?

No question about it.
