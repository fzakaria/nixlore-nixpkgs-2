From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authenticator: init at 4.0.3
Date: Mon, 03 May 2021 04:45:30 +0000
Message-ID: <121542.rc624871965@nixpkgs.nixlore.dev>
In-Reply-To: <121542.patch.96567bb1ff10@nixpkgs.nixlore.dev>
References: <121542@nixpkgs.nixlore.dev> <121542.patch.96567bb1ff10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121542#discussion_r624871965
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/authenticator/default.nix b/pkgs/applications/misc/authenticator/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    gdk-pixbuf
> +    glib
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    # See https://gitlab.gnome.org/World/Authenticator/-/blob/master/build-aux/com.belmoussaoui.Authenticator.Devel.json
> +    (gst_all_1.gst-plugins-good.overrideAttrs (old: {
> +      patches = [
> +        #(fetchpatch {

Also, it would be nice to link to the upstream gst repo in a comment for more context.
