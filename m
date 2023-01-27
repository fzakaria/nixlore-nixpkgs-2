From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Fri, 27 Jan 2023 22:49:26 +0000
Message-ID: <210477.rc1089523698@nixpkgs.nixlore.dev>
In-Reply-To: <210477.rc1088886891@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.rc1088886891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1089523698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/library/dtkgui/default.nix b/pkgs/desktops/deepin/library/dtkgui/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    dtkcore
> +    librsvg
> +    qtimageformats
> +    freeimage
> +  ];

This cannot be added via the qt wrapper or another variable?
