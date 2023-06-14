From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcher: 1.7.9 -> 1.18.4
Date: Wed, 14 Jun 2023 14:21:42 +0000
Message-ID: <237626.rc1229704020@nixpkgs.nixlore.dev>
In-Reply-To: <237626.patch.637962c0de84@nixpkgs.nixlore.dev>
References: <237626@nixpkgs.nixlore.dev> <237626.patch.637962c0de84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237626#discussion_r1229704020
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
> @@ -77,8 +76,8 @@ stdenv.mkDerivation rec {
>      description = "Flash OS images to SD cards and USB drives, safely and easily";
>      homepage = "https://etcher.io/";
>      license = licenses.asl20;
> -    maintainers = [ maintainers.shou ];
> -    platforms = [ "i686-linux" "x86_64-linux" ];
> +    maintainers = with maintainers; [shou jared-davis ];

```suggestion
    maintainers = with maintainers; [ shou jared-davis ];
```
