From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yabai: 5.0.6 -> 5.0.7
Date: Mon, 28 Aug 2023 18:21:05 +0000
Message-ID: <251789.rc1307760502@nixpkgs.nixlore.dev>
In-Reply-To: <251789.patch.87456a91ccb4@nixpkgs.nixlore.dev>
References: <251789@nixpkgs.nixlore.dev> <251789.patch.87456a91ccb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251789#discussion_r1307760502
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -53,7 +53,7 @@ in
>  
>      src = fetchzip {
>        url = "https://github.com/koekeishiya/yabai/releases/download/v${version}/yabai-v${version}.tar.gz";
> -      sha256 = "sha256-wpm9VnR4yPk6Ybo/V2DMLgRcSzDl3dWGSKDCjYfz+xQ=";
> +      sha256 = "sha256-6RtA3xFOVwTYrfHE72Qa65kDSwv/3/NQ8z4bVCsm9Fc=";

```suggestion
      hash = "sha256-6RtA3xFOVwTYrfHE72Qa65kDSwv/3/NQ8z4bVCsm9Fc=";
```
