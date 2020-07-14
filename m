From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spigot: init at 20200101
Date: Tue, 14 Jul 2020 21:09:54 +0000
Message-ID: <90061.rc454646991@nixpkgs.nixlore.dev>
In-Reply-To: <90061.patch.a15778c1e0e7@nixpkgs.nixlore.dev>
References: <90061@nixpkgs.nixlore.dev> <90061.patch.a15778c1e0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90061#discussion_r454646991
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/spigot/default.nix b/pkgs/tools/misc/spigot/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  buildInputs = [ gmp ];
> +
> +  doCheck = true; # not cross
> +
> +  strictDeps = true;
> +
> +  meta = with lib; {
> +    description = "a command-line exact real calculator";

```suggestion
    description = "A command-line exact real calculator";
```

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
