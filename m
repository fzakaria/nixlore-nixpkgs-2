From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/static-web-server: create module which uses upstream systemd units
Date: Mon, 26 Jun 2023 23:49:52 +0000
Message-ID: <226977.rc1242948989@nixpkgs.nixlore.dev>
In-Reply-To: <226977.patch.b520edce0259@nixpkgs.nixlore.dev>
References: <226977@nixpkgs.nixlore.dev> <226977.patch.b520edce0259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226977#discussion_r1242948989
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9769,6 +9769,11 @@
>        fingerprint = "1147 43F1 E707 6F3E 6F4B  2C96 B9A8 B592 F126 F8E8";
>      }];
>    };
> +  mac-chaffee = {

please put this in a separate commit that precedes the other commit(s)
```
maintainers: add mac-chaffee
```
