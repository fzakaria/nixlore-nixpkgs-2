From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libimobiledevice and friends: upgrade and cleanup
Date: Fri, 03 Jun 2022 15:08:33 +0000
Message-ID: <174072.rc889034058@nixpkgs.nixlore.dev>
In-Reply-To: <174072.patch.3eb7843e6ee0@nixpkgs.nixlore.dev>
References: <174072@nixpkgs.nixlore.dev> <174072.patch.3eb7843e6ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174072#discussion_r889034058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libirecovery/default.nix b/pkgs/development/libraries/libirecovery/default.nix
> @@ -46,10 +48,9 @@ stdenv.mkDerivation rec {
> [...]
>      '';
>      homepage = "https://github.com/libimobiledevice/libirecovery";
> -    license = licenses.lgpl21;
> +    license = licenses.lgpl21Only;
>      maintainers = with maintainers; [ nh2 ];
>      mainProgram = "irecovery";
> -    # Upstream description says it works on more platforms, but packager hasn't tried that yet
>      platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
