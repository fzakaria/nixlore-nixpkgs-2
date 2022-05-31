From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanotts: init at 2021-2-22
Date: Tue, 31 May 2022 20:03:52 +0000
Message-ID: <175266.rc886084432@nixpkgs.nixlore.dev>
In-Reply-To: <175266.rc885834978@nixpkgs.nixlore.dev>
References: <175266@nixpkgs.nixlore.dev> <175266.rc885834978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175266#discussion_r886084432
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/nanotts/default.nix b/pkgs/tools/audio/nanotts/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  substituteInPlace "src/main.cpp" --replace "/usr/share/pico/lang" "$out/share/lang"
> +  echo "" > update_build_version.sh
> +  '';
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m 0755 nanotts $out/bin/
> +    mkdir $out/share
> +    cp -r $src/lang $out/share/lang

i edited the suggestion
