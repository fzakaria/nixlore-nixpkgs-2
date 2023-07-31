From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-gpib: init at 4.3.6
Date: Mon, 31 Jul 2023 18:40:41 +0000
Message-ID: <245677.rc1279730933@nixpkgs.nixlore.dev>
In-Reply-To: <245677@nixpkgs.nixlore.dev>
References: <245677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245677#discussion_r1279730933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/linux-gpib/linux-gpib-kernel/default.nix b/pkgs/applications/science/electronics/linux-gpib/linux-gpib-kernel/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/linux-gpib/files/linux-gpib%20for%203.x.x%20and%202.6.x%20kernels/${version}/${pname}-${version}.tar.gz";
> +    hash = "sha256-Gze4xrvkhEgn+J5Jhrycezjp2uhlD1v6aX0WGv4J2Jg=";
> +  };
> +
> +  unpackPhase = ''
> +    tar xf $src
> +    tar xf ${pname}-${version}/${pname}-kernel-${version}.tar.gz

```suggestion
    tar xf linux-gpib-${version}/linux-gpib-kernel-${version}.tar.gz
```
