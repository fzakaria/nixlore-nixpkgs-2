From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnote: init at 0.3.4
Date: Sun, 13 Feb 2022 23:47:39 +0000
Message-ID: <156699.rc805434613@nixpkgs.nixlore.dev>
In-Reply-To: <156699.patch.fe350bee92ae@nixpkgs.nixlore.dev>
References: <156699@nixpkgs.nixlore.dev> <156699.patch.fe350bee92ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156699#discussion_r805434613
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rnote/default.nix b/pkgs/applications/graphics/rnote/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    substituteInPlace meson_post_install.py --replace "gtk-update-icon-cache" "gtk4-update-icon-cache"
> +    popd
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/flxzt/rnote";
> +    description = "Simple drawing application to create handwritten notes";
> +    license = licenses.gpl3Plus;

```suggestion
    license = licenses.gpl3Only;
```
I don't see any indication of GPLv3+ in the repo.
