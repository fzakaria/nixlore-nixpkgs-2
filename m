From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxi-tools: init at 1.21
Date: Sat, 02 Jan 2021 20:20:44 +0000
Message-ID: <107227.rc550917442@nixpkgs.nixlore.dev>
In-Reply-To: <107227.patch.5c56cfd61b1f@nixpkgs.nixlore.dev>
References: <107227@nixpkgs.nixlore.dev> <107227.patch.5c56cfd61b1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107227#discussion_r550917442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblxi/default.nix b/pkgs/development/libraries/liblxi/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "129m0k2wrlgs25qkskynljddqspasla1x8iq51vmg38nhnilpqf6";
> +  };
> +
> +  preConfigure = "./autogen.sh";
> +
> +  buildInputs = [ libtirpc avahi libxml2 ];
> +  nativeBuildInputs = [ autoreconfHook pkgconfig rpcsvc-proto ];

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config rpcsvc-proto ];

  buildInputs = [ libtirpc avahi libxml2 ];
```
