From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xplugd: init at 1.4
Date: Sun, 25 Jul 2021 07:31:55 +0000
Message-ID: <131368.rc676100287@nixpkgs.nixlore.dev>
In-Reply-To: <131368.rc676042659@nixpkgs.nixlore.dev>
References: <131368@nixpkgs.nixlore.dev> <131368.rc676042659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131368#discussion_r676100287
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xplugd/default.nix b/pkgs/tools/X11/xplugd/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "troglobit";
> +    repo = "xplugd";
> +    rev = "v${version}";
> +    sha256 = "11vjr69prrs4ir9c267zwq4g9liipzrqi0kmw1zg95dbn7r7zmql";
> +  };
> +
> +  nativeBuildInputs = with xorg; [ libX11 libXi libXrandr libXext ];
> +  buildInputs = [ pkgconfig autoreconfHook ];

Thank you, done
