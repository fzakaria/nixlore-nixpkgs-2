From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] survex: init at 1.2.44
Date: Tue, 08 Jun 2021 09:44:24 +0000
Message-ID: <126145.rc647289255@nixpkgs.nixlore.dev>
In-Reply-To: <126145.patch.fb41ef3aaf69@nixpkgs.nixlore.dev>
References: <126145@nixpkgs.nixlore.dev> <126145.patch.fb41ef3aaf69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126145#discussion_r647289255
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/survex/default.nix b/pkgs/applications/misc/survex/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, ffmpeg
> +, proj
> +, perl532
> +, unscii
> +, python
> +, libGL
> +, libGLU
> +, x11

Please don't use aliases in Nixpkgs derivations.

https://github.com/NixOS/nixpkgs/blob/7e529086a7ce588380178733a42ff2a293ac080c/pkgs/top-level/aliases.nix#L875

```suggestion
, xlibsWrapper
```
