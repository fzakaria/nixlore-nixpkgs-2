From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Sat, 17 Oct 2020 15:27:26 +0000
Message-ID: <98093.rc506953893@nixpkgs.nixlore.dev>
In-Reply-To: <98093.patch.e71198d9f07e@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.patch.e71198d9f07e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r506953893
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tes3cmd/default.nix b/pkgs/games/tes3cmd/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  buildInputs = [ perlPackages.perl ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp tes3cmd $out/bin/tes3cmd
> +  '';
> +}

please add a meta section for tes3cmd
