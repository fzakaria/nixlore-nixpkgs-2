From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authenticator: init at 4.0.3
Date: Sun, 02 May 2021 23:12:23 +0000
Message-ID: <121542.rc624797271@nixpkgs.nixlore.dev>
In-Reply-To: <121542.rc624792769@nixpkgs.nixlore.dev>
References: <121542@nixpkgs.nixlore.dev> <121542.rc624792769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121542#discussion_r624797271
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/authenticator/default.nix b/pkgs/applications/misc/authenticator/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    # See https://gitlab.gnome.org/World/Authenticator/-/blob/master/build-aux/com.belmoussaoui.Authenticator.Devel.json
> +    (gst_all_1.gst-plugins-good.overrideAttrs (old: {
> +      patches = [
> +        #(fetchpatch {
> +        #  url = "https://gitlab.gnome.org/World/Authenticator/-/raw/master/build-aux/767.patch";
> +        #  sha256 = "1g3zkfs248p8wvrvplwrl38vylqsafv6vapfr1nj5kg7ndfrgilf";
> +        #})
> +        ./767.patch

maybe try to reproduce it with a minimal example and create an issue for it, if it's a general issue

debugging that can be a different task than this pr
