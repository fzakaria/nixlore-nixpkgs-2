From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Wed, 31 Aug 2022 16:56:36 +0000
Message-ID: <187730.rc959817900@nixpkgs.nixlore.dev>
In-Reply-To: <187730.patch.6b45d2a1d2c6@nixpkgs.nixlore.dev>
References: <187730@nixpkgs.nixlore.dev> <187730.patch.6b45d2a1d2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187730#discussion_r959817900
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    gst_all_1.gst-plugins-bad
> +  ];
> +
> +  doCheck = true;
> +
> +  passthru.updateScript = gnome.updateScript {
> +    packageName = pname;
> +  };

This is not a GNOME package so the GNOME update script does not work.
