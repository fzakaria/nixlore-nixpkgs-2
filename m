From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdtoolkit: init at 3.2.8
Date: Sat, 21 Aug 2021 09:40:49 +0000
Message-ID: <132174.rc693332168@nixpkgs.nixlore.dev>
In-Reply-To: <132174.patch.d9aff0adcd00@nixpkgs.nixlore.dev>
References: <132174@nixpkgs.nixlore.dev> <132174.patch.d9aff0adcd00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132174#discussion_r693332168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gdtoolkit/default.nix b/pkgs/development/tools/gdtoolkit/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Scony/godot-gdscript-toolkit";
> +    description = "Independent set of GDScript tools - parser, linter and formatter";
> +    license = licenses.mit;
> +    platforms = platforms.unix;

```suggestion
```
set by buildPythonApplication
