From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kooha: init at 1.1.1
Date: Sun, 11 Apr 2021 21:17:43 +0000
Message-ID: <119102.rc611247294@nixpkgs.nixlore.dev>
In-Reply-To: <119102.rc611197146@nixpkgs.nixlore.dev>
References: <119102@nixpkgs.nixlore.dev> <119102.rc611197146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119102#discussion_r611247294
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kooha/default.nix b/pkgs/applications/video/kooha/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    appstream-glib
> +    desktop-file-utils
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    gobject-introspection

Apparently they aren't. So just leftover of me throwing the kitchen sink at trying to get it to work. Removed.
