From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Convert Eclipse from Docbook to CommonMark
Date: Sat, 13 Feb 2021 09:07:58 +0000
Message-ID: <106532.c778587577@nixpkgs.nixlore.dev>
In-Reply-To: <106532@nixpkgs.nixlore.dev>
References: <106532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106532#issuecomment-778587577
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please run the following command to run `prettier`:

```
nix-shell -I nixpkgs=channel:nixos-unstable -p nodePackages.prettier --run 'prettier --prose-wrap never --write doc/builders/packages/eclipse.section.md'
```
