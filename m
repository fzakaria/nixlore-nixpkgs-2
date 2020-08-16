From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.2.6 -> 0.3.0
Date: Sun, 16 Aug 2020 00:37:21 +0000
Message-ID: <95533.r468025275@nixpkgs.nixlore.dev>
In-Reply-To: <95533@nixpkgs.nixlore.dev>
References: <95533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95533#pullrequestreview-468025275
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks OK. Tested on NixOS with:
```
nix-build -A openrct2 https://github.com/oxzi/nixpkgs/archive/4be616d51e9e42e054ebdfb29947a66f761063a4.tar.gz
```

Booted it up but I don't have RC2 files so there's nothing more I can test.

Reviewed-by: endgame <endgame@users.noreply.github.com>
