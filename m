From: "jdupak" <jdupak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] QtRvSim: init at 0.9.1
Date: Mon, 07 Mar 2022 17:41:18 +0000
Message-ID: <163128.rc820946644@nixpkgs.nixlore.dev>
In-Reply-To: <163128.rc820763263@nixpkgs.nixlore.dev>
References: <163128@nixpkgs.nixlore.dev> <163128.rc820763263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163128#discussion_r820946644
X-GitHub-Login: jdupak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/computer-architecture/qtrvsim/default.nix b/pkgs/applications/science/computer-architecture/qtrvsim/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    };
> +    nativeBuildInputs = [ cmake wrapQtAppsHook ];
> +    buildInputs = [ qtbase ];
> +    meta = with lib; {
> +        description = "RISC-V CPU simulator for education purposes";
> +        longDescription = ''
> +          RISC-V CPU simulator for education purposes with pipeline and cache visualization.
> +          Developed at FEE CTU for computer architecturs classes.

fixed
