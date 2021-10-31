From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Package.panda3d: init at 1.10.10
Date: Sun, 31 Oct 2021 21:08:04 +0000
Message-ID: <143874.rc739876360@nixpkgs.nixlore.dev>
In-Reply-To: <143874.patch.1217a4250ef9@nixpkgs.nixlore.dev>
References: <143874@nixpkgs.nixlore.dev> <143874.patch.1217a4250ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143874#discussion_r739876360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panda3d/default.nix b/pkgs/development/python-modules/panda3d/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    autoPatchelfHook
> +  ];
> +
> +  pythonImportsCheck = [ "panda3d" "panda3d.core" ];
> +
> +  meta = with lib; {
> +    homepage = "https://www.panda3d.org";
> +    description = ''

This is to long for description. Maybe move to longDescription?
