From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sun, 25 Apr 2021 22:28:33 +0000
Message-ID: <120479.rc619888844@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc619639932@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc619639932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r619888844
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manimpango/default.nix b/pkgs/development/python-modules/manimpango/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  meta = with lib; {
> +    description = "ManimPango is a C binding for Pango using Cython";
> +    longDescription = ''
> +      ManimPango is a C binding for Pango using Cython, which is internally
> +      used in Manim to render (non-LaTeX) text.
> +    '';
> +    homepage = "https://github.com/ManimCommunity/ManimPango";
> +    license = licenses.gpl3;

by the github license page gpl3only
