From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tunnelx: init at 2023-07-nix
Date: Thu, 29 Jun 2023 11:49:08 +0000
Message-ID: <239739.rc1246512522@nixpkgs.nixlore.dev>
In-Reply-To: <239739.patch.35ec55c81382@nixpkgs.nixlore.dev>
References: <239739@nixpkgs.nixlore.dev> <239739.patch.35ec55c81382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239739#discussion_r1246512522
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/tunnelx/default.nix b/pkgs/applications/gis/tunnelx/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "tunnelx";
> +  version = "v2023-07-nix";
> +
> +  src = fetchFromGitHub {
> +    owner = "CaveSurveying";
> +    repo = "tunnelx";
> +    rev = "8c455ec27e4e9ea754cd87a4e2e0f0b2bc558b88";

```suggestion
    rev = "v${version}";
```
