From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LottieConverter: init at r0.1.1 & rlottie: init at v0.1
Date: Mon, 10 Aug 2020 11:42:35 +0000
Message-ID: <94197.rc467847525@nixpkgs.nixlore.dev>
In-Reply-To: <94197.rc467821446@nixpkgs.nixlore.dev>
References: <94197@nixpkgs.nixlore.dev> <94197.rc467821446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94197#discussion_r467847525
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rlottie/default.nix b/pkgs/development/libraries/rlottie/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  outputs = [ "out" "dev" ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = [
> +    "-DLIB_INSTALL_DIR=lib"

Just replacing `cmake` with `meson` and `ninja` and removing `cmakeFlags` should hopefully be enough.
