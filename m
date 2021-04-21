From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 09:43:38 +0000
Message-ID: <120009.rc617366765@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.c1a7235f7366@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.c1a7235f7366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617366765
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debian-inspector/default.nix b/pkgs/development/python-modules/debian-inspector/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pname = "debian_inspector";
> +    inherit version;
> +    sha256 = "fd29a02b925a4de0d7bb00c29bb05f19715a304bc10ef7b9ad06a93893dc3a8c";
> +  };
> +
> +  preConfigure = ''
> +    rm configure
> +  '';

```suggestion
  dontConfigure = true;
```
