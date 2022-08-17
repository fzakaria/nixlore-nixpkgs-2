From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: reorganize latest versions
Date: Wed, 17 Aug 2022 13:46:58 +0000
Message-ID: <186834.rc947956556@nixpkgs.nixlore.dev>
In-Reply-To: <186834.patch.45e6c607d6fe@nixpkgs.nixlore.dev>
References: <186834@nixpkgs.nixlore.dev> <186834.patch.45e6c607d6fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186834#discussion_r947956556
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -12,30 +12,46 @@ let
> [...]
> +    openSha256 = "sha256-GCCDnaDsbXTmbCYZBCM3fpHmOSWti/DkBJwYrRGAMPI=";
> +    settingsSha256 = "sha256-kBELMJCIWD9peZba14wfCoxsi3UXO3ehFYcVh4nvzVg=";
> +    persistencedSha256 = "sha256-P8oT7g944HvNk2Ot/0T0sJM7dZs+e0d+KwbwRrmsuDY=";
> +  };
>  
> -  beta = generic {
> +  # "Latest New Feature Branch"
> +  # 'official' maturity

```suggestion
```
