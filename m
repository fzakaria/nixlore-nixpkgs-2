From: "albakham" <albakham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-music: init at 0.11.0
Date: Sat, 25 Jul 2020 14:13:06 +0000
Message-ID: <93817.rc460408777@nixpkgs.nixlore.dev>
In-Reply-To: <93817.rc460406325@nixpkgs.nixlore.dev>
References: <93817@nixpkgs.nixlore.dev> <93817.rc460406325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93817#discussion_r460408777
X-GitHub-Login: albakham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    semver
> +  ]
> +   ++ lib.optional chromecastSupport PyChromecast
> +   ++ lib.optional keyringSupport keyring
> +   ++ lib.optional serverSupport bottle
> +  ;
> +
> +  strictDeps = false;

I'll add a reference to https://github.com/NixOS/nixpkgs/issues/56943
