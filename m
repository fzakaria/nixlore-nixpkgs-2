From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: add inkcut extension
Date: Tue, 24 Nov 2020 17:57:15 +0000
Message-ID: <98491.rc529771141@nixpkgs.nixlore.dev>
In-Reply-To: <98491.patch.297d1d6b83c9@nixpkgs.nixlore.dev>
References: <98491@nixpkgs.nixlore.dev> <98491.patch.297d1d6b83c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98491#discussion_r529771141
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/inkcut/default.nix b/pkgs/applications/misc/inkcut/default.nix
> @@ -49,6 +55,16 @@ buildPythonApplication rec {
>    dontWrapQtApps = true;
>    makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ];
>  
> +  postInstall = ''
> +    mkdir -p $out/share/inkscape/extensions
> +
> +    ls plugins/inkscape/*

Debugging statement spotted ;)
