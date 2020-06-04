From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Thu, 04 Jun 2020 06:53:15 +0000
Message-ID: <89408.rc435029890@nixpkgs.nixlore.dev>
In-Reply-To: <89408.patch.a739d310c1dc@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev> <89408.patch.a739d310c1dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#discussion_r435029890
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libucl/default.nix b/pkgs/development/libraries/libucl/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "libucl";
> +  version = "0.8.1";
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  nativeBuildInputs = [ pkgconfig autoconf automake libtool ];

```suggestion
  nativeBuildInputs = [ pkgconfig autoreconfHook ];
```
