From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: prepend to ISO menu labels
Date: Mon, 22 May 2023 10:54:05 +0000
Message-ID: <223610.c1557001319@nixpkgs.nixlore.dev>
In-Reply-To: <223610@nixpkgs.nixlore.dev>
References: <223610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223610#issuecomment-1557001319
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR does not eval anymore.
```
error: attribute 'type' already defined at /home/raito/.cache/nixpkgs-review/pr-223610-1/nixpkgs/nixos/modules/installer/cd-dvd/iso-image.nix:485:7

       at /home/raito/.cache/nixpkgs-review/pr-223610-1/nixpkgs/nixos/modules/installer/cd-dvd/iso-image.nix:490:7:

          489|       example = "zstd -Xcompression-level 6";
          490|       type = types.str;
             |       ^
          491|     };
(use '--show-trace' to show detailed location information)
```
