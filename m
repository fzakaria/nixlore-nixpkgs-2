From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Sun, 10 Apr 2022 16:59:07 +0000
Message-ID: <167220.rc846813956@nixpkgs.nixlore.dev>
In-Reply-To: <167220.rc846037120@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.rc846037120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r846813956
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +  ];
> +
> +  configurePhase = ''
> +    BUILD_TYPE=Release
> +    #BUILD_TYPE=Debug
> +
> +    mkdir build && cd build
> +    cmake \

Should be, I will change this.

Is there any mechanism to build debug flavour of packages? I think it is a good idea to have production by default, but have an option to install debug version as well.
