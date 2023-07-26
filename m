From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ubootOdroidN2: init
Date: Wed, 26 Jul 2023 00:55:52 +0000
Message-ID: <245100.rc1274256741@nixpkgs.nixlore.dev>
In-Reply-To: <245100@nixpkgs.nixlore.dev>
References: <245100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245100#discussion_r1274256741
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/meson64-tools/default.nix b/pkgs/misc/meson64-tools/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    )
> +  '';
> +
> +  makeFlags = [ "PREFIX=$(out)/bin" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/angerman/meson64-tools";
> +    description = "Tools for Amlogic Meson ARM64 platforms";

```suggestion
    description = "Tools for Amlogic G12 platforms";
```

Meson would be mostly redundant here. You won't find non-meson Amlogic SoCs, especially not G12. And G12 is all AArch64.
