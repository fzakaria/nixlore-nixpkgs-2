From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uarmsolver: init at 0.2.4
Date: Sun, 04 Sep 2022 11:26:04 +0000
Message-ID: <188274.rc962296936@nixpkgs.nixlore.dev>
In-Reply-To: <188274.patch.f91bf752854c@nixpkgs.nixlore.dev>
References: <188274@nixpkgs.nixlore.dev> <188274.patch.f91bf752854c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188274#discussion_r962296936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/uarmsolver/default.nix b/pkgs/applications/science/machine-learning/uarmsolver/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "uarmsolver";

```suggestion
  pname = "uarmsolver";
```
