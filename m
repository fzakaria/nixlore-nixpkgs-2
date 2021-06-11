From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaidan: init at 0.8.0
Date: Fri, 11 Jun 2021 14:49:14 +0000
Message-ID: <125884.rc650040169@nixpkgs.nixlore.dev>
In-Reply-To: <125884.patch.afb3f23075f6@nixpkgs.nixlore.dev>
References: <125884@nixpkgs.nixlore.dev> <125884.patch.afb3f23075f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125884#discussion_r650040169
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qxmpp/default.nix b/pkgs/development/libraries/qxmpp/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pkg-config
> +    gstreamer
> +    gst-plugins-bad
> +    gst-plugins-base
> +    gst-plugins-good
> +  ]);
> +  cmakeFlags = [
> +    "-DWITH_GSTREAMER=ON"

This option should only be added when `withGstreamer` is `true`
