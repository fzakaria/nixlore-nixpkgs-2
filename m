From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 4.5.4 -> 5.0.2
Date: Mon, 03 Apr 2023 19:18:11 +0000
Message-ID: <224075.rc1156364337@nixpkgs.nixlore.dev>
In-Reply-To: <224075.patch.86a6243b9885@nixpkgs.nixlore.dev>
References: <224075@nixpkgs.nixlore.dev> <224075.patch.86a6243b9885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224075#discussion_r1156364337
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -15,13 +15,13 @@ buildGoModule rec {
> [...]
> +    sha256 = "sha256-0pykj3vgnxjaya9krq5l9wvxrfazgcxq0la7dg60wqnbyksl2my1";
>    };
>  
>    # avoid finding test and development commands
>    modRoot = "kustomize";
>  
> -  vendorSha256 = "sha256-beIbeY/+k2NgotGw5zQFkYuqMKlwctoxuToZfiFlCm4=";
> +  vendorSha256 = "sha256-wVdB9fTLYg7Ma0dRgDt7X7ncN0+04DyT8kp2+/aQ018=";

```suggestion
  vendorHash = "sha256-wVdB9fTLYg7Ma0dRgDt7X7ncN0+04DyT8kp2+/aQ018=";
```
