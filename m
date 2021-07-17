From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 56.0.0 -> 59.0.0
Date: Sat, 17 Jul 2021 18:46:25 +0000
Message-ID: <130248.rc671730539@nixpkgs.nixlore.dev>
In-Reply-To: <130248.rc670753635@nixpkgs.nixlore.dev>
References: <130248@nixpkgs.nixlore.dev> <130248.rc670753635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130248#discussion_r671730539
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

> With nixpkgs-fmt the output will depend on how the code was formatted initially. The developer still has some input on how they want to format their code. If there is no rule for a complicated case, the code will be left alone. For nixpkgs this approach will be preferable since it minimizes the diff.

It does not enforce the formatting if the input is like this.
