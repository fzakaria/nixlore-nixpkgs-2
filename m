From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbmc: init at 5.63.0
Date: Thu, 18 Aug 2022 00:25:21 +0000
Message-ID: <181597.rc948548226@nixpkgs.nixlore.dev>
In-Reply-To: <181597.rc948535231@nixpkgs.nixlore.dev>
References: <181597@nixpkgs.nixlore.dev> <181597.rc948535231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181597#discussion_r948548226
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cbmc/default.nix b/pkgs/applications/science/logic/cbmc/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  # TODO: add jbmc support
> +  cmakeFlags = [ "-DWITH_JBMC=OFF" "-Dsat_impl=cadical" "-Dcadical_INCLUDE_DIR=${cadical.dev}/include" ];
> +
> +  preConfigure = ''
> +    # fix library_check.sh interpreter error
> +    patchShebangs .
> +  '';

Done
