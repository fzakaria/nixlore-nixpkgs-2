From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glimpse: init at 0.2.0
Date: Tue, 10 Nov 2020 22:37:11 +0000
Message-ID: <103288.rc520918615@nixpkgs.nixlore.dev>
In-Reply-To: <103288.rc520887297@nixpkgs.nixlore.dev>
References: <103288@nixpkgs.nixlore.dev> <103288.rc520887297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103288#discussion_r520918615
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/glimpse/default.nix b/pkgs/applications/graphics/glimpse/default.nix
> @@ -0,0 +1,197 @@
> [...]
> +
> +  postPatch = ''
> +    ln -s ${gtk-doc}/share/gtk-doc/data/gtk-doc.make .
> +  '';
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkgconfig

Done
