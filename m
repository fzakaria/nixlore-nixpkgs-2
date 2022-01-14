From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Fri, 14 Jan 2022 16:06:44 +0000
Message-ID: <153072.rc784966807@nixpkgs.nixlore.dev>
In-Reply-To: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r784966807
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,258 @@
> [...]
> +
> +    EnableEGLCapture 0
> +
> +    #CommandFuser ${pkgs.psmisc}/bin/fuser
> +    #CommandXdpyInfo ${pkgs.xorg.xdpyinfo}/bin/xdpyinfo
> +    #CommandXmodmap ${pkgs.xorg.xmodmap}/bin/xmodmap
> +    #CommandXkbComp ${pkgs.xorg.xkbcomp}/bin/xkbcomp
> +    #CommandXauth ${nxserver}/NX/bin/nxauth

I'm guessing these are comments, so maybe we should get rid of or uncomment them?
