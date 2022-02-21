From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klee: build with klee-uclibc
Date: Mon, 21 Feb 2022 02:53:32 +0000
Message-ID: <156413.rc810744426@nixpkgs.nixlore.dev>
In-Reply-To: <156413.rc810710066@nixpkgs.nixlore.dev>
References: <156413@nixpkgs.nixlore.dev> <156413.rc810710066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156413#discussion_r810744426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/klee-uclibc.nix b/pkgs/applications/science/logic/klee/klee-uclibc.nix
> @@ -0,0 +1,91 @@
> [...]
> +    kleeClang
> +    kleeLLVM
> +    kleePython
> +    which
> +  ];
> +
> +  # No need - this is a bitcode build.
> +  hardeningDisable = [ "all" ];

I am not that into compilters but I just trust you here.
