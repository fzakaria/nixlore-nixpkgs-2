From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce -frandom-seed
Date: Mon, 14 Dec 2020 20:57:46 +0000
Message-ID: <102251.c744706139@nixpkgs.nixlore.dev>
In-Reply-To: <102251@nixpkgs.nixlore.dev>
References: <102251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102251#issuecomment-744706139
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 09:40 14.12.20, Guillaume Girol wrote:
> It looks like the hash is enough:

That sounds like a flaw in Nix but appears to be on purpose:
https://github.com/NixOS/nix/blame/1b79b5b983a6c775766bd0d1c7881042188998b8/src/libstore/references.cc#L91

While writing the code in the setup-hook I did expect this to be
implemented proper aka. scanning for the entire store path not just some
substring.
