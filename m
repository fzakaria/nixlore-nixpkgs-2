From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/firefox: correct manual generation
Date: Sat, 05 Dec 2020 08:28:51 +0000
Message-ID: <105955.c739146658@nixpkgs.nixlore.dev>
In-Reply-To: <105955@nixpkgs.nixlore.dev>
References: <105955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105955#issuecomment-739146658
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use
```
nix-build pkgs/top-level/release.nix -A manual
```
perhaps with added `-Q --keep-failed`.

On current master I see `<section xml:id="troubleshooting">` generated even when the nesting is fixed.  So far I don't know why.
