From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lfimg: init at 87b1f6b
Date: Thu, 24 Mar 2022 17:20:59 +0000
Message-ID: <165544.rc834551767@nixpkgs.nixlore.dev>
In-Reply-To: <165544.rc834419211@nixpkgs.nixlore.dev>
References: <165544@nixpkgs.nixlore.dev> <165544.rc834419211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165544#discussion_r834551767
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lfimg/default.nix b/pkgs/tools/misc/lfimg/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  dontBuild = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 lfrun $out/bin/lfrun

This might also help fix your issues with it not working properly
