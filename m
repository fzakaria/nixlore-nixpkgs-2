From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/unifi-video module and supporting packages
Date: Fri, 23 Apr 2021 04:59:22 +0000
Message-ID: <120297.rc618938277@nixpkgs.nixlore.dev>
In-Reply-To: <120297.patch.e1438cae5395@nixpkgs.nixlore.dev>
References: <120297@nixpkgs.nixlore.dev> <120297.patch.e1438cae5395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120297#discussion_r618938277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/jsvc/default.nix b/pkgs/tools/system/jsvc/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  src = fetchurl {
> +	url = "https://downloads.apache.org//commons/daemon/source/commons-daemon-${version}-src.tar.gz";
> +    sha256 = "1nrr6ggy6h20r9zyv14vx6vc9p1w6l8fl9fn6i8dx2hrq6kk2bjw";
> +  };
> +
> +  buildInputs = [ pkgs.commonsDaemon ];
> +  nativeBuildInputs = [ pkgs.jdk pkgs.makeWrapper ];

```suggestion
  buildInputs = [ commonsDaemon ];
  nativeBuildInputs = [ jdk makeWrapper ];
```
