From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.lamdera: init at 1.0.1
Date: Tue, 30 Aug 2022 00:20:26 +0000
Message-ID: <188783.rc957896728@nixpkgs.nixlore.dev>
In-Reply-To: <188783.patch.c335189e81d3@nixpkgs.nixlore.dev>
References: <188783@nixpkgs.nixlore.dev> <188783.patch.c335189e81d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188783#discussion_r957896728
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/lamdera.nix b/pkgs/development/compilers/elm/packages/lamdera.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "1.0.1";
> +
> +  src = fetchurl {
> +    url = "https://static.lamdera.com/bin/linux/lamdera-v${version}";
> +    sha256 = "15dee9df5d4e71b07a65fbd89d0f7dcd8c3e7ba05fe2b0e7a30d29bbd1239d9f";
> +  };
> +
> +  unpackPhase = ":";

```suggestion
  dontUnpack = true;
```
