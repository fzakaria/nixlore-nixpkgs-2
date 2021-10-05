From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/antennas: add service
Date: Tue, 05 Oct 2021 21:35:22 +0000
Message-ID: <139286.rc722724831@nixpkgs.nixlore.dev>
In-Reply-To: <139286.patch.efba6e40cd71@nixpkgs.nixlore.dev>
References: <139286@nixpkgs.nixlore.dev> <139286.patch.efba6e40cd71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139286#discussion_r722724831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/antennas/default.nix b/pkgs/servers/antennas/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, mkYarnPackage, fetchFromGitHub, nodejs }:
> +
> +mkYarnPackage rec {
> +  pname = "antennas";
> +
> +  version = "3.1+5e1f7375";

```suggestion
  pname = "antennas";
  version = "3.1+5e1f7375";
```
Please use the unstable format.
