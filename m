From: "devins2518" <devins2518@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsp-layout: init at unstable-2021-05-10
Date: Sat, 29 May 2021 17:34:21 +0000
Message-ID: <124878.rc641964138@nixpkgs.nixlore.dev>
In-Reply-To: <124878.rc641961640@nixpkgs.nixlore.dev>
References: <124878@nixpkgs.nixlore.dev> <124878.rc641961640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124878#discussion_r641964138
X-GitHub-Login: devins2518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bsp-layout/default.nix b/pkgs/tools/misc/bsp-layout/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "phenax";
> +    repo = pname;
> +    rev = "726b850b79eabdc6f4d236cff52e434848cb55e3";
> +    sha256 = "1wqlzbz7l9vz37gin2zckrnxkkabnd7x5mi9pb0x96w4yhld5mx6";
> +  };
> +
> +  nativeBuildInputs = [ pkgs.makeWrapper pkgs.git ];
> +  buildInputs = [ pkgs.bspwm pkgs.bc ];

Fixed
