From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 56.0.0 -> 59.0.0
Date: Wed, 21 Jul 2021 11:13:17 +0000
Message-ID: <130248.rc673880984@nixpkgs.nixlore.dev>
In-Reply-To: <130248.rc670753635@nixpkgs.nixlore.dev>
References: <130248@nixpkgs.nixlore.dev> <130248.rc670753635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130248#discussion_r673880984
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -1,69 +1,138 @@
> [...]
> +    docbook_xsl
> +    gettext
> +    gtest
> +    libxslt
> +    pkg-config
> +    rake
> +  ]
> +  ++ optional withGUI wrapQtAppsHook;

So then it's just a style choice. Considering we're moving towards having this stuff handled by tools in general, I find it rather pointless to discuss as we don't have a style guide.
