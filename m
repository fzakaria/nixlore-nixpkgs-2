From: "podocarp" <podocarp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sioyek: init at 1.1.0
Date: Fri, 08 Apr 2022 11:47:50 +0000
Message-ID: <167023.rc846031316@nixpkgs.nixlore.dev>
In-Reply-To: <167023.rc841246862@nixpkgs.nixlore.dev>
References: <167023@nixpkgs.nixlore.dev> <167023.rc841246862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167023#discussion_r846031316
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    install -Dm755 sioyek $out/bin/sioyek
> +    install -Dm644 tutorial.pdf $out/bin/tutorial.pdf
> +    install -Dm644 -t $out/bin/ pdf_viewer/{keys,prefs}.config
> +    cp -r pdf_viewer/shaders $out/bin/
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 resource/sioyek-icon-linux.png $out/usr/share/icons/sioyek-icon-linux.png

Ok will try it out and change!
