From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-video-wlr: init at 2020-08-03
Date: Fri, 07 Aug 2020 22:48:58 +0000
Message-ID: <94713.rc467317555@nixpkgs.nixlore.dev>
In-Reply-To: <94713.patch.716cd39e8924@nixpkgs.nixlore.dev>
References: <94713@nixpkgs.nixlore.dev> <94713.patch.716cd39e8924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94713#discussion_r467317555
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qt-video-wlr/default.nix b/pkgs/applications/misc/qt-video-wlr/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      wayland-protocols
> +      wlroots
> +      libxkbcommon
> +      qtbase
> +      qtmultimedia
> +  ];
> +
> +  qtWrapperArgs = [ ''--prefix PATH : $out/bin/qt-video-wlr --prefix GST_PLUGIN_PATH : ${gstreamerPath}'' ];

```suggestion
  qtWrapperArgs = [
    "--prefix PATH : $out/bin/qt-video-wlr"
    "--prefix GST_PLUGIN_PATH : ${gstreamerPath}"
  ];
```
