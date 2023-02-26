From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xcrysden: 1.6.2
Date: Sun, 26 Feb 2023 05:11:33 +0000
Message-ID: <218239.rc1118020818@nixpkgs.nixlore.dev>
In-Reply-To: <218239.patch.8bed881cb17e@nixpkgs.nixlore.dev>
References: <218239@nixpkgs.nixlore.dev> <218239.patch.8bed881cb17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218239#discussion_r1118020818
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/xcrysden/default.nix b/pkgs/applications/science/chemistry/xcrysden/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +}:
> +
> +let
> +  bwidget = rec {
> +    ver = "1.9.13";
> +    tgz = "bwidget-${ver}.tar.gz";
> +    src = fetchurl {
> +      url = "http://sourceforge.net/projects/tcllib/files/BWidget/${ver}/${tgz}";

I think there is a sourceforge mirror that people normally use.  If you grep through Nixpkgs for `mirror://sourceforge`, you should hopefully find some examples of how to write this.
