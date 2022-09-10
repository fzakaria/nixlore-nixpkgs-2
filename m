From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] debian-hostname: init at 3.23
Date: Sat, 10 Sep 2022 22:12:16 +0000
Message-ID: <190312.rc967708489@nixpkgs.nixlore.dev>
In-Reply-To: <190312.patch.9d8ebb0b5866@nixpkgs.nixlore.dev>
References: <190312@nixpkgs.nixlore.dev> <190312.patch.9d8ebb0b5866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190312#discussion_r967708489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hostname-debian/default.nix b/pkgs/tools/networking/hostname-debian/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "3.23";
> +
> +  src = fetchurl {
> +    url = "https://deb.debian.org/debian/pool/main/h/hostname/hostname_${version}.tar.gz";
> +    sha256 = "sha256-vG0ZVLIoSYaf+LKmAuOfCLFwL2htS1jdeSfN61tIdu8=";
> +  };
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
