From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jtdx: init at 159
Date: Mon, 12 Dec 2022 18:18:37 +0000
Message-ID: <188003.rc1046216289@nixpkgs.nixlore.dev>
In-Reply-To: <188003.patch.300da0e8684b@nixpkgs.nixlore.dev>
References: <188003@nixpkgs.nixlore.dev> <188003.patch.300da0e8684b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188003#discussion_r1046216289
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jtdxhamlib/default.nix b/pkgs/development/libraries/jtdxhamlib/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    swig
> +    pkg-config
> +    libtool
> +    autoconf
> +    automake

will this work with autoreconfHook instead of separate autoconf/automake deps?
