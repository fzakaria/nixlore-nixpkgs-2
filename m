From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Tue, 31 Jan 2023 09:08:01 +0000
Message-ID: <200788.rc1091637865@nixpkgs.nixlore.dev>
In-Reply-To: <200788.rc1091579217@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev> <200788.rc1091579217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#discussion_r1091637865
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  ];
> +  buildInputs = [
> +    openssl
> +    fontconfig
> +  ];
> +
> +  postInstall = ''
> +    cp ${go-turbo}/bin/turbo $out/bin/go-turbo

I wasn't sure if linking would be safe if garbage collection was run later. Do you know?
