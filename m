From: "andyrichardson" <andyrichardson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] figma: init at 0.8.1
Date: Thu, 02 Sep 2021 11:06:40 +0000
Message-ID: <136387.rc700979970@nixpkgs.nixlore.dev>
In-Reply-To: <136387.rc700523699@nixpkgs.nixlore.dev>
References: <136387@nixpkgs.nixlore.dev> <136387.rc700523699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136387#discussion_r700979970
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/figma/default.nix b/pkgs/applications/graphics/figma/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +    # Link icons
> +    mkdir -p $out/share/icons
> +    cp -r ${figma-exec}/share/icons/. $out/share/icons/
> +
> +    # Link desktop item
> +    mkdir -p $out/share/applications
> +    ln -s ${desktop-item}/share/applications/* $out/share/applications

@legend thanks for the suggestion - amended :+1:
