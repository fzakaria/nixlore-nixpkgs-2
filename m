From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Mon, 23 Nov 2020 20:53:35 +0000
Message-ID: <104694.rc528989170@nixpkgs.nixlore.dev>
In-Reply-To: <104694.rc528987233@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev> <104694.rc528987233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#discussion_r528989170
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    # NOTE: The degree to which gstreamer actually works is unclear
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-bad
> +  ];
> +
> +  KIVY_HOME = "/build";

please try to avoid referencing the build directory. references to it will cause it to fail
