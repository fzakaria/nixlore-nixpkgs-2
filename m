From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Wed, 02 Feb 2022 13:40:09 +0000
Message-ID: <141883.rc797616148@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.fd756a5fd183@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.fd756a5fd183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r797616148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qimgv/default.nix b/pkgs/applications/graphics/qimgv/default.nix
> @@ -22,23 +23,31 @@ mkDerivation rec {
> [...]
>    nativeBuildInputs = [
>      cmake
>      pkg-config
> +    wrapQtAppsHook
>    ];
>  
> -  buildInputs = [
> +  propagatedBuildInputs = [

Do we really need all of this?
