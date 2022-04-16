From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdvbcsa: add package
Date: Sat, 16 Apr 2022 02:22:39 +0000
Message-ID: <168617.rc851574538@nixpkgs.nixlore.dev>
In-Reply-To: <168617.patch.d89adda6ea57@nixpkgs.nixlore.dev>
References: <168617@nixpkgs.nixlore.dev> <168617.patch.d89adda6ea57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168617#discussion_r851574538
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdvbcsa/default.nix b/pkgs/development/libraries/libdvbcsa/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  pname = "libdvbcsa";
> +  version = "1.1.0";
> +
> +  src = fetchurl {
> +    url = "http://get.videolan.org/libdvbcsa/${version}/${pname}-${version}.tar.gz";
> +    sha256 = "4db78af5cdb2641dfb1136fe3531960a477c9e3e3b6ba19a2754d046af3f456d";
> +  };
> +

```suggestion
  doCheck = true;
```
