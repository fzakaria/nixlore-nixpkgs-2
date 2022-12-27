From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: init at 0.10.0
Date: Tue, 27 Dec 2022 03:45:26 +0000
Message-ID: <207781.rc1057423283@nixpkgs.nixlore.dev>
In-Reply-To: <207781.patch.28354ec5d1d9@nixpkgs.nixlore.dev>
References: <207781@nixpkgs.nixlore.dev> <207781.patch.28354ec5d1d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207781#discussion_r1057423283
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/allmark/default.nix b/pkgs/servers/allmark/default.nix
> @@ -0,0 +1,27 @@
> +{ buildGoPackage, fetchFromGitHub, lib }:
> +
> +buildGoPackage rec {
> +  pname = "allmark";
> +  version = "0.10.0";
> +
> +  src = fetchFromGitHub {
> +  owner = "andreaskoch";

```suggestion
    owner = "andreaskoch";
```
