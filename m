From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Fri, 27 Jan 2023 12:36:12 +0000
Message-ID: <210477.rc1088914203@nixpkgs.nixlore.dev>
In-Reply-To: <210477.rc1088886891@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.rc1088886891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1088914203
X-GitHub-Login: NickCao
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

`dtkcore` is required in `dtkgui.pc`, not sure about the rest.
