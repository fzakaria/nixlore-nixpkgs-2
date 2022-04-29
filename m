From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Fri, 29 Apr 2022 19:50:40 +0000
Message-ID: <168787.rc862101265@nixpkgs.nixlore.dev>
In-Reply-To: <168787.rc851566204@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev> <168787.rc851566204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#discussion_r862101265
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +        pciutils
> +        usbutils
> +        edid-decode
> +      ];
> +      recommendedPrograms = [
> +        mcelog
> +        hdparm
> +        systemd # (systemd-analyze)

Related: There are well defined config options now #166792
