From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g203-led: init at 20210508-git
Date: Tue, 15 Jun 2021 09:52:56 +0000
Message-ID: <126729.rc651633874@nixpkgs.nixlore.dev>
In-Reply-To: <126729.rc650923864@nixpkgs.nixlore.dev>
References: <126729@nixpkgs.nixlore.dev> <126729.rc650923864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126729#discussion_r651633874
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/g203-led/default.nix b/pkgs/tools/misc/g203-led/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    ]))
> +  ];
> +
> +  postPatch = ''
> +    patchShebangs g203-led.py
> +  '';
> +
> +  doBuild = false;

Good catch, I just removed it since true is the default
