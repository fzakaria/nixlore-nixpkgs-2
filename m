From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Populate meta.pkgConfigModules for more packages
Date: Tue, 08 Aug 2023 13:42:02 +0000
Message-ID: <247939.rc1287140878@nixpkgs.nixlore.dev>
In-Reply-To: <247939.patch.94a6ca907fcf@nixpkgs.nixlore.dev>
References: <247939@nixpkgs.nixlore.dev> <247939.patch.94a6ca907fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247939#discussion_r1287140878
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxkbcommon/default.nix b/pkgs/development/libraries/libxkbcommon/default.nix
> @@ -63,5 +63,9 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ primeos ttuegel ];
>      mainProgram = "xkbcli";
>      platforms = with platforms; unix;
> +    pkgConfigModules = [
> +      "xkbcommon"

```suggestion
      "xkbcommon"
      "xkbcommon-x11"
```
