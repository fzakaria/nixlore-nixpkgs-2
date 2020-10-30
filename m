From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-shell-extension-pop-shell: init at 1.0.0
Date: Fri, 30 Oct 2020 13:19:58 +0000
Message-ID: <102150.rc515090265@nixpkgs.nixlore.dev>
In-Reply-To: <102150.rc515083425@nixpkgs.nixlore.dev>
References: <102150@nixpkgs.nixlore.dev> <102150.rc515083425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102150#discussion_r515090265
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/pop-shell/default.nix b/pkgs/desktops/gnome-3/extensions/pop-shell/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/usr/* $out
> +    rmdir $out/usr
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = ''

Added
