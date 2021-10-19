From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 19 Oct 2021 07:55:49 +0000
Message-ID: <141883.rc731591475@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.50e94b9f2fa1@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.50e94b9f2fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r731591475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvg/default.nix b/pkgs/development/libraries/openvg/default.nix
> @@ -56,4 +60,45 @@ rec {
> [...]
>      '';
>    });
> +
> +  monkvg = stdenv.mkDerivation rec {
> +    pname = "monkvg";
> +    version = "2a04624";
> +
> +    nativeBuildInputs = [ autoconf automake libtool ];

Could be simplified with autoreconfHook
