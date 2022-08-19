From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Fri, 19 Aug 2022 17:59:14 +0000
Message-ID: <181171.rc950442829@nixpkgs.nixlore.dev>
In-Reply-To: <181171.rc949693275@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev> <181171.rc949693275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#discussion_r950442829
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/offpunk/default.nix b/pkgs/applications/networking/browsers/offpunk/default.nix
> @@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      wrapProgram $out/bin/offpunk \
>          --set PYTHONPATH "$PYTHONPATH" \
> -        --set PATH ${lib.makeBinPath otherDependencies}
> +        --suffix PATH ${lib.makeBinPath otherDependencies}

`[ less timg xdg-utils xsel ]`
