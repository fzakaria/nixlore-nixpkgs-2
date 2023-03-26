From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gscreenshot: init at 3.4.0
Date: Sun, 26 Mar 2023 16:13:23 +0000
Message-ID: <221692.rc1148588604@nixpkgs.nixlore.dev>
In-Reply-To: <221692.rc1147732153@nixpkgs.nixlore.dev>
References: <221692@nixpkgs.nixlore.dev> <221692.rc1147732153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221692#discussion_r1148588604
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

reporting to nixpkgs-fmt may be a good idea. using formatters in general is a little fraught at the moment because there's no official style guide, just fixing the one issue is probably better for now.
