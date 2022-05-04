From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Wed, 04 May 2022 20:37:34 +0000
Message-ID: <169296.rc865345686@nixpkgs.nixlore.dev>
In-Reply-To: <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r865345686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +, developerBuild ? false
> +, decryptSslTraffic ? false
> +, debug ? false
> +}:
> +
> +let
> +
> +  stdenvActual = if stdenv.cc.isClang then llvmPackages_5.stdenv else stdenv;

Did you try if we can bump this? What is limiting this? Can we link an issue?
