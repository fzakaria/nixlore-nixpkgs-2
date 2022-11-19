From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamos-devkit: init at 0.20221101
Date: Sat, 19 Nov 2022 02:57:58 +0000
Message-ID: <201671.rc1027022717@nixpkgs.nixlore.dev>
In-Reply-To: <201671.patch.c4e46d958cff@nixpkgs.nixlore.dev>
References: <201671@nixpkgs.nixlore.dev> <201671.patch.c4e46d958cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201671#discussion_r1027022717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/steamos-devkit/default.nix b/pkgs/development/tools/steamos-devkit/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    pynacl
> +    pysdl2
> +    signalslot
> +    six
> +  ];
> +
> +  patchPhase = ''
> +    cp setup/shiv-linux-setup.py setup.py

Please symlink or move.

Also why do we need to do that? Does sourceRoot not work here?
