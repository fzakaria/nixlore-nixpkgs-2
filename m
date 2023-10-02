From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Mon, 02 Oct 2023 22:15:34 +0000
Message-ID: <258301.rc1343215989@nixpkgs.nixlore.dev>
In-Reply-To: <258301.rc1342883618@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev> <258301.rc1342883618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#discussion_r1343215989
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-x/default.nix b/pkgs/applications/emulators/dosbox-x/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    yad
> +    zlib
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace vs/sdlnet/ltmain.sh vs/sdlnet/acinclude/libtool.m4 --replace /usr/bin/file ${file}/bin/file
> +    patchShebangs .
> +  '';

I think this is moot now, please give it a whirl and re-open if not.
