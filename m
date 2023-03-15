From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Wed, 15 Mar 2023 07:42:21 +0000
Message-ID: <218870.rc1136643051@nixpkgs.nixlore.dev>
In-Reply-To: <218870.patch.819d1d78e3ef@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.patch.819d1d78e3ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1136643051
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
> @@ -0,0 +1,311 @@
> [...]
> +      # example, cffi has cffi-grovel, cffi-toolchain etc.  By
> +      # default, only the `pname` system is build.
> +      #
> +      # .asd's not listed in `systems` are removed in
> +      # installPhase. This prevents asdf from referring to uncompiled
> +      # systems on run time.
> +      #
> +      # Also useful when the pname is differrent than the system name,

```suggestion
      # Also useful when the pname is different than the system name,
```
