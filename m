From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Fri, 12 Nov 2021 08:40:09 +0000
Message-ID: <131891.rc748068296@nixpkgs.nixlore.dev>
In-Reply-To: <131891.r804530180@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.r804530180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r748068296
X-GitHub-Login: uri-canva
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

The package isn't maintained anymore, the last version available here is 1.1, and the bitbucket repo doesn't exist anymore. Brew uses the macports mirror as a source too. This doesn't look like a healthy package to add.

Unfortunately it doesn't seem like `iconutil` is open source, and I couldn't find any other alternatives, so we might be stuck with it.
