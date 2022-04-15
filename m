From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Fri, 15 Apr 2022 14:01:19 +0000
Message-ID: <168787.rc851286653@nixpkgs.nixlore.dev>
In-Reply-To: <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev> <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#discussion_r851286653
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  '';
> + 
> +  meta = with lib; {
> +    description = "Probe for hardware, check operability and find drivers";
> +    homepage = "github.com/linuxhw/hw-probe";
> +    platforms = with platforms; (linux ++ freebsd ++ netbsd ++ openbsd);
> +    license = [ licenses.lgpl21 licenses.bsdOriginal ];
> +    maintainers = with maintainers; [  ];

I'm aware that contribution guidelines require a maintainer. Sorry about that!

I'm happy to leave this PR unmerged, since I'm not too keen to take on any maintainer tasks and only use this package once every few years.
