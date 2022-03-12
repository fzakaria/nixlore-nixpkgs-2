From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libva1: 1.7.3 -> 1.8.3; libva*: add SuperSandro2000 as maintainer
Date: Sat, 12 Mar 2022 20:50:50 +0000
Message-ID: <163710.rc825349099@nixpkgs.nixlore.dev>
In-Reply-To: <163710.patch.f8ca3a909962@nixpkgs.nixlore.dev>
References: <163710@nixpkgs.nixlore.dev> <163710.patch.f8ca3a909962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163710#discussion_r825349099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libva/utils.nix b/pkgs/development/libraries/libva/utils.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/intel/libva-utils";
>      changelog = "https://raw.githubusercontent.com/intel/libva-utils/${version}/NEWS";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ primeos ];
> +    maintainers = with maintainers; [ primeos SuperSandro2000 ];

```suggestion
    maintainers = with maintainers; [ SuperSandro2000 ];
```
