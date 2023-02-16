From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xemu: init at 0.7.84
Date: Thu, 16 Feb 2023 09:56:27 +0000
Message-ID: <216528.rc1108252979@nixpkgs.nixlore.dev>
In-Reply-To: <216528.rc1108224875@nixpkgs.nixlore.dev>
References: <216528@nixpkgs.nixlore.dev> <216528.rc1108224875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216528#discussion_r1108252979
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/xemu/default.nix b/pkgs/applications/emulators/xemu/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    exec = "xemu";
> +    icon = "xemu";
> +  })] ;
> +
> +  preConfigure = let
> +    branch = "master";
> +    commit = "d8fa50e524c22f85ecb2e43108fd6a5501744351";
> +  in ''

Originally, it was between `stdenv.mkDerivation` and the input, but the other guy suggested it should be moved here
