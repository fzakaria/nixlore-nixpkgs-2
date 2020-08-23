From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: 3.0.3 -> 3.0.4
Date: Sun, 23 Aug 2020 09:33:51 +0000
Message-ID: <96077.c678751774@nixpkgs.nixlore.dev>
In-Reply-To: <96077@nixpkgs.nixlore.dev>
References: <96077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96077#issuecomment-678751774
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Valodim This breaks etesync-dav. I suggest we add a `postPatch` replacing `==` by `>=`.
