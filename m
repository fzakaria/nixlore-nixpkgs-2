From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deterministic-uname: init
Date: Tue, 10 Jan 2023 21:41:47 +0000
Message-ID: <210102.rc1066374047@nixpkgs.nixlore.dev>
In-Reply-To: <210102.rc1066358040@nixpkgs.nixlore.dev>
References: <210102@nixpkgs.nixlore.dev> <210102.rc1066358040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210102#discussion_r1066374047
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fake-uname/default.nix b/pkgs/build-support/fake-uname/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = ./fake-uname.sh;
> +
> +  dir = "bin";
> +  isExecutable = true;
> +
> +  inherit coreutils getopt;
> +
> +  uSystem = stdenv.buildPlatform.uname.system;

fix'd
