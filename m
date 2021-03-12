From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3-openvino: init at 2021.2
Date: Fri, 12 Mar 2021 23:42:22 +0000
Message-ID: <116114.rc593509496@nixpkgs.nixlore.dev>
In-Reply-To: <116114.patch.2d25c6fbf2d0@nixpkgs.nixlore.dev>
References: <116114@nixpkgs.nixlore.dev> <116114.patch.2d25c6fbf2d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116114#discussion_r593509496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvino/default.nix b/pkgs/development/libraries/openvino/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  my_py = python.withPackages (ps: with ps; [
> +  ]);
> +
> +in
> +
> +stdenv.mkDerivation rec {
> +  version = "2021.2";
> +  pname = "openvino";

```suggestion
  pname = "openvino";
  version = "2021.2";
```
