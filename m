From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: allow empty hash
Date: Sun, 02 Aug 2020 17:28:26 +0000
Message-ID: <89885.c667702355@nixpkgs.nixlore.dev>
In-Reply-To: <89885@nixpkgs.nixlore.dev>
References: <89885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89885#issuecomment-667702355
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nevermind, I can actually use a nix unstable release:
```
nix-env -i -A nixpkgs.nixUnstable
```
