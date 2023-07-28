From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.flet: init at 0.6.2
Date: Fri, 28 Jul 2023 15:01:14 +0000
Message-ID: <229482.rc1277671391@nixpkgs.nixlore.dev>
In-Reply-To: <229482.rc1277446693@nixpkgs.nixlore.dev>
References: <229482@nixpkgs.nixlore.dev> <229482.rc1277446693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229482#discussion_r1277671391
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flet-core/default.nix b/pkgs/development/python-modules/flet-core/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nativeBuildInputs = with python3.pkgs; [
> +    poetry-core
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    typing-extensions
> +    repath
> +  ];

Fixed in ae735c533cd091ff54df7425c6695edba08fede1 ddc1932de9bd88c5ea2fd9a54d3ac68270057590 c7437c5836ae7b0c9436d3b468bbba0197c524ee and two more in e66ea733b0374cff001e3132cf366214e60a75f0 and 92d6b02a3399172d9cd604d04847bc8fdb52a7ad
