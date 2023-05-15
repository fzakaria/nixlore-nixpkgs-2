From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Mon, 15 May 2023 09:52:45 +0000
Message-ID: <231940.rc1193604842@nixpkgs.nixlore.dev>
In-Reply-To: <231940.patch.740953402c9a@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.patch.740953402c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1193604842
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/module/module.nix b/pkgs/top-level/module/module.nix
> @@ -0,0 +1,176 @@
> [...]
> +      type = types.coercedTo types.str lib.systems.elaborate types.attrs;
> +      description = lib.mdDoc ''
> +        Specifies the platform where the package will be built. This is
> +        optional; by default Nixpkgs will perform native compilation.
> +
> +        By default, packages are built on the system where it runs, but
> +        you can change where they're built. Setting this option will
> +        cause NixOS to be cross-compiled.

```suggestion
        Setting this option will cause NixOS to be cross-compiled.
```

The first sentence is redundant with the one before.
