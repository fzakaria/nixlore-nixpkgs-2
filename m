From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Sun, 18 Sep 2022 11:36:29 +0000
Message-ID: <189091.rc973706235@nixpkgs.nixlore.dev>
In-Reply-To: <189091.rc969661221@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.rc969661221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r973706235
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    mkdir -p "$out/share/gnome-shell/extensions/${uuid}"
> +    cp -r dist/* "$out/share/gnome-shell/extensions/${uuid}/"
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Next-gen Clipboard Manager for Gnome Shell";
> +    license = licenses.gpl2Only;

I corrected it to `gpl2Plus` based on this: https://github.com/oae/gnome-shell-pano/commit/d727754349769278dde2d025c20e686d03f404b3
