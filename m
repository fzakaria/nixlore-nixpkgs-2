From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] degrib: init at 2.25
Date: Wed, 14 Jun 2023 12:22:44 +0000
Message-ID: <237714.rc1229521495@nixpkgs.nixlore.dev>
In-Reply-To: <237714.patch.787f64dbbc3a@nixpkgs.nixlore.dev>
References: <237714@nixpkgs.nixlore.dev> <237714.patch.787f64dbbc3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237714#discussion_r1229521495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/degrib/default.nix b/pkgs/applications/science/misc/degrib/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    cp --no-preserve=mode ${zlib.static}/lib/libz.a zlib
> +    mkdir -p ../bin
> +  '';
> +
> +  hardeningDisable = [ "format" ];
> +
> +  # There seems to be no way to override the install prefix due to hardcoded
> +  # paths

```suggestion
  # There seems to be no way to override the install prefix due to hardcoded paths
```
