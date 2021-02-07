From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/generic: allowAlises -> allowAliases
Date: Sun, 07 Feb 2021 03:37:50 +0000
Message-ID: <112255.c774587738@nixpkgs.nixlore.dev>
In-Reply-To: <112255@nixpkgs.nixlore.dev>
References: <112255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112255#issuecomment-774587738
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My rebuild fails now like this:

```
error: attribute 'allowAliases' missing, at /etc/nixos/nixpkgs/pkgs/stdenv/generic/default.nix:156:16
```
