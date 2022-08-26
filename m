From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Fri, 26 Aug 2022 12:28:58 +0000
Message-ID: <188389.rc955992128@nixpkgs.nixlore.dev>
In-Reply-To: <188389.patch.bc307040f3d1@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev> <188389.patch.bc307040f3d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#discussion_r955992128
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/git/mirage.nix b/pkgs/development/ocaml-modules/git/mirage.nix
> @@ -0,0 +1,90 @@
> [...]
> +, logs
> +, ke
> +}:
> +
> +buildDunePackage {
> +  pname = "git-mirage";
> +
> +  inherit (git) version src minimalOCamlVersion;

```suggestion
  inherit (git) version src;
```
