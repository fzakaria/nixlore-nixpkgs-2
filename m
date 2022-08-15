From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Mon, 15 Aug 2022 00:54:18 +0000
Message-ID: <186689.rc945368397@nixpkgs.nixlore.dev>
In-Reply-To: <186689.patch.1824a128a150@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.patch.1824a128a150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r945368397
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
> @@ -0,0 +1,134 @@
> [...]
> +    qtquicktimeline
> +  ]
> +    ++ lib.optional withConnectivity qtconnectivity
> +    ++ lib.optional withMultimedia qtmultimedia
> +    ++ lib.optional withWebKit qtwebkit
> +    ++ lib.optional withWebSockets qtwebsockets
> +    ++ lib.optional withLocation qtlocation
> +  ;

Isn't specifying them once in `buildInputs` enough?
