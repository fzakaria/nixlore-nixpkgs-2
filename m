From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libation: init at 11.1.0
Date: Mon, 04 Sep 2023 00:39:33 +0000
Message-ID: <252999.rc1314345672@nixpkgs.nixlore.dev>
In-Reply-To: <252999@nixpkgs.nixlore.dev>
References: <252999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252999#discussion_r1314345672
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/libation/default.nix b/pkgs/applications/misc/libation/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    libXext
> +    libXrandr
> +    fontconfig
> +    glew
> +
> +    # For file dialog
> +    gtk3
> +    gdk-pixbuf

In what cases does it need those file dialog dependencies? It seems to work fine without them. But maybe that's just because a 'on my machine' scenario.
