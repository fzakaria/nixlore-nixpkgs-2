From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/unifi-video module and supporting packages
Date: Fri, 23 Apr 2021 05:00:51 +0000
Message-ID: <120297.rc618938679@nixpkgs.nixlore.dev>
In-Reply-To: <120297.patch.73609958b528@nixpkgs.nixlore.dev>
References: <120297@nixpkgs.nixlore.dev> <120297.patch.73609958b528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120297#discussion_r618938679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unifi-video/default.nix b/pkgs/servers/unifi-video/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pname = "unifi-video";
> +  version = "3.10.13";
> +  src = fetchurl {
> +    url = "https://dl.ui.com/firmwares/ufv/v${version}/unifi-video.Debian9_amd64.v${version}.deb";
> +    sha256 = "06mxjdizs4mhm1by8kj4pg5hhdi8ns6x75ggwyp1k6zb26jvvdny";
> +  };
> +
> +  buildInputs = [ jre8 jsvc lsb-release libcap utillinux ];

```suggestion
  buildInputs = [ jre8 jsvc lsb-release libcap util-linux ];
```
