From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cpm: init at 0.35.1
Date: Sat, 16 Jul 2022 08:26:24 +0000
Message-ID: <181551.rc922651267@nixpkgs.nixlore.dev>
In-Reply-To: <181551.rc922586620@nixpkgs.nixlore.dev>
References: <181551@nixpkgs.nixlore.dev> <181551.rc922586620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181551#discussion_r922651267
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cpm/default.nix b/pkgs/development/tools/cpm/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  dontConfigure = true;
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p ${placeholder "out"}/share/cpm/
> +    cp ./cmake/CPM.cmake ${placeholder "out"}/share/cpm/

Ah, thank you for pointing it out!
