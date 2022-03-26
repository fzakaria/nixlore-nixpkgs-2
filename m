From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qwt: 6.1 -> 6.2
Date: Sat, 26 Mar 2022 13:15:42 +0000
Message-ID: <165335.rc835763954@nixpkgs.nixlore.dev>
In-Reply-To: <165335.patch.f405c5987407@nixpkgs.nixlore.dev>
References: <165335@nixpkgs.nixlore.dev> <165335.patch.f405c5987407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165335#discussion_r835763954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/pothos/default.nix b/pkgs/applications/radio/pothos/default.nix
> @@ -38,7 +38,7 @@ mkDerivation rec {
>    nativeBuildInputs = [ cmake pkg-config doxygen wrapQtAppsHook ];
>  
>    buildInputs = [
> -    pcre poco qtbase qtsvg libsForQt5.qwt nlohmann_json
> +    pcre poco qtbase qtsvg libsForQt5.qwt6_1 nlohmann_json

```suggestion
    pcre poco qtbase qtsvg qwt6_1 nlohmann_json
```
Same as caneda.
