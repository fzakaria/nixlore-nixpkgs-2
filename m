From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anylogic-ple: init at 8.8.6
Date: Wed, 12 Apr 2023 09:02:10 +0000
Message-ID: <224169.rc1163838761@nixpkgs.nixlore.dev>
In-Reply-To: <224169.patch.8d67ec131eaf@nixpkgs.nixlore.dev>
References: <224169@nixpkgs.nixlore.dev> <224169.patch.8d67ec131eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224169#discussion_r1163838761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/anylogic/default.nix b/pkgs/applications/science/logic/anylogic/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    version = "8.8.2";
> +
> +    src = fetchurl {
> +      url = "https://files.anylogic.com/${pname}-${version}.linux.x86_64.tgz.bin";
> +      sha256 = "0n372fq6q1pr0y3qxwdf5xxx9phmlyrjjgji861qilrqdg4cmzcp";
> +    };
> +
> +    nativeBuildInputs = [copyDesktopItems gnutar];

```suggestion
    nativeBuildInputs = [ copyDesktopItems ];
```
gnutar is part of stdenv IIRC
