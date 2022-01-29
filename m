From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btdu: init at 0.3.1
Date: Sat, 29 Jan 2022 14:12:28 +0000
Message-ID: <157197.rc795057060@nixpkgs.nixlore.dev>
In-Reply-To: <157197.rc795051813@nixpkgs.nixlore.dev>
References: <157197@nixpkgs.nixlore.dev> <157197.rc795051813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157197#discussion_r795057060
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btdu/default.nix b/pkgs/tools/misc/btdu/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    sourceRoot = ".";
> +
> +    postUnpack = ''
> +      mv ae-${_d_ae_ver} "ae"
> +    '';
> +
> +
> +    nativeBuildInputs = [ ldc dub gdc dtools dmd ncurses ];

Thx for the input!
It actually works without the ncurses as a buildInput, so that is why I kept it that way. 

I will test multiple variations of the d compilers to see what works.
