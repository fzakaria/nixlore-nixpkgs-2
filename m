From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 56.0.0 -> 59.0.0
Date: Thu, 15 Jul 2021 19:37:22 +0000
Message-ID: <130248.rc670753635@nixpkgs.nixlore.dev>
In-Reply-To: <130248.patch.bf2f800d2ada@nixpkgs.nixlore.dev>
References: <130248@nixpkgs.nixlore.dev> <130248.patch.bf2f800d2ada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130248#discussion_r670753635
X-GitHub-Login: SuperSandro2000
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

```suggestion
  ] ++ optional withGUI wrapQtAppsHook;
```
