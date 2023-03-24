From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gscreenshot: init at 3.4.0
Date: Fri, 24 Mar 2023 15:20:26 +0000
Message-ID: <221692.rc1147732153@nixpkgs.nixlore.dev>
In-Reply-To: <221692.patch.6134a7c1016f@nixpkgs.nixlore.dev>
References: <221692@nixpkgs.nixlore.dev> <221692.patch.6134a7c1016f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221692#discussion_r1147732153
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscreenshot/default.nix b/pkgs/applications/graphics/gscreenshot/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    slop
> +    xclip
> +  ] ++ (with python3Packages; [
> +    pillow
> +    pygobject3
> +    setuptools
> +    (lib.optional (!waylandSupport) xlib) # not needed for wayland build
> +  ]);

formatting here is a bit off. at the first comment you seem to lose two spaces of indentation that we might want to keep for clarity
