From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: 1.22.0 -> 1.23.0
Date: Mon, 03 Jul 2023 21:35:49 +0000
Message-ID: <241292.rc1251294591@nixpkgs.nixlore.dev>
In-Reply-To: <241292.patch.21b1b3b13175@nixpkgs.nixlore.dev>
References: <241292@nixpkgs.nixlore.dev> <241292.patch.21b1b3b13175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241292#discussion_r1251294591
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -21,7 +21,7 @@ in buildGoModule rec {
>      "-X github.com/kong/deck/cmd.COMMIT=${short_hash}"
>    ];
>  
> -  vendorSha256 = "sha256-rir8z1IwQenTvihHWaA7dx6Nn45M82ulCNRJuQlUhEM=";
> +  vendorSha256 = "sha256-brd+gtIHIarMv3l6O6JMDPRFlMwKSLZjBABAvByUC6o=";

```suggestion
  vendorHash = "sha256-brd+gtIHIarMv3l6O6JMDPRFlMwKSLZjBABAvByUC6o=";
```
