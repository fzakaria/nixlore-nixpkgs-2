From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-cli: 0.12.1 -> 0.17.0
Date: Wed, 24 Mar 2021 17:25:27 +0000
Message-ID: <117492.rc600703730@nixpkgs.nixlore.dev>
In-Reply-To: <117492.patch.aec7d6444e77@nixpkgs.nixlore.dev>
References: <117492@nixpkgs.nixlore.dev> <117492.patch.aec7d6444e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117492#discussion_r600703730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-cli/default.nix b/pkgs/development/arduino/arduino-cli/default.nix
> @@ -4,18 +4,18 @@ let
> [...]
>      };
>  
>      subPackages = [ "." ];
>  
> -    vendorSha256 = "03yj2iar63qm10fw3jh9fvz57c2sqcmngb0mj5jkhbnwf8nl7mhc";
> +    vendorSha256 = "kPIhG6lsH+0IrYfdlzdv/X/cUQb22Xza9Q6ywjKae/4=";
>  
>      doCheck = false;

Can you look if we could enable tests?
