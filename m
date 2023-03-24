From: "davisrichard437" <davisrichard437@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gscreenshot: init at 3.4.0
Date: Fri, 24 Mar 2023 15:09:21 +0000
Message-ID: <221692.rc1147717622@nixpkgs.nixlore.dev>
In-Reply-To: <221692.rc1147687237@nixpkgs.nixlore.dev>
References: <221692@nixpkgs.nixlore.dev> <221692.rc1147687237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221692#discussion_r1147717622
X-GitHub-Login: davisrichard437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscreenshot/default.nix b/pkgs/applications/graphics/gscreenshot/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    xclip
> +  ] else [ ])
> +    ++ (with python3Packages; [
> +    pillow
> +    pygobject3
> +    setuptools
> +    (if waylandSupport then null else xlib) # not needed for wayland build
> +  ]);

I didn't know those functions existed, thank you so much!
