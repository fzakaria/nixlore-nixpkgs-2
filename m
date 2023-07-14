From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Fri, 14 Jul 2023 08:04:16 +0000
Message-ID: <242681.rc1263432289@nixpkgs.nixlore.dev>
In-Reply-To: <242681.patch.df21f9e39c90@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.patch.df21f9e39c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1263432289
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +in
> +crystal.buildCrystalPackage rec {
> +  pname = "Collision";
> +  version = "3.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "GeopJr";
> +    repo = pname;

```suggestion
    repo = "Collision";
```

See: https://github.com/nix-community/nixpkgs-lint/issues/21
