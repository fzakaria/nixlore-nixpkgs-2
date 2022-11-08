From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiptop-py: init at 0.2.8
Date: Tue, 08 Nov 2022 11:17:00 +0000
Message-ID: <199076.rc1016483902@nixpkgs.nixlore.dev>
In-Reply-To: <199076.patch.4b52514b43ce@nixpkgs.nixlore.dev>
References: <199076@nixpkgs.nixlore.dev> <199076.patch.4b52514b43ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199076#discussion_r1016483902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tiptop-py/default.nix b/pkgs/tools/system/tiptop-py/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    py-cpuinfo
> +    distro
> +    psutil
> +    rich
> +    textual
> +  ];
> +
> +  checkInputs = [ python3.pkgs.pytest ];

Please use pytestCheckHook
