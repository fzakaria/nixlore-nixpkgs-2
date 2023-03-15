From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Wed, 15 Mar 2023 07:41:32 +0000
Message-ID: <218870.rc1136642264@nixpkgs.nixlore.dev>
In-Reply-To: <218870.patch.819d1d78e3ef@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.patch.819d1d78e3ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1136642264
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
> @@ -0,0 +1,311 @@
> [...]
> +      # these should be packages built with `build-asdf-system`
> +      # TODO(kasper): use propagatedBuildInputs
> +      lispLibs ? [],
> +
> +      # Derivation containing the CL implementation package
> +      pkg,
> +
> +      # Name of the Lisp exectable

```suggestion
      # Name of the Lisp executable
```
