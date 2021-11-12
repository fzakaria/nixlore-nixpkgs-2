From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Fri, 12 Nov 2021 12:22:21 +0000
Message-ID: <131891.rc748238698@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc748068296@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc748068296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r748238698
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/makeicns/default.nix b/pkgs/applications/graphics/makeicns/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  meta = with lib; {
> +    description = "Creation of icns files from other image types";
> +    longDescription = ''
> +      This program lets you convert all kinds of images to Apple's icns format
> +      on the command line.
> +    '';
> +    license = with licenses; [ mit ];
> +    homepage = "http://www.amnoid.de/icns/makeicns.html";

Indeed, it's a mess. 

I think this is the best we're going to get looking at what Homebrew and MacPorts do, as you say.
