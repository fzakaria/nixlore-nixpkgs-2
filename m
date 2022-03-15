From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klee: build with klee-uclibc
Date: Tue, 15 Mar 2022 23:20:28 +0000
Message-ID: <156413.rc827492966@nixpkgs.nixlore.dev>
In-Reply-To: <156413.rc810710066@nixpkgs.nixlore.dev>
References: <156413@nixpkgs.nixlore.dev> <156413.rc810710066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156413#discussion_r827492966
X-GitHub-Login: numinit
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

I removed it. I thought it was also causing problems I was running into but turns out it wasn't.
