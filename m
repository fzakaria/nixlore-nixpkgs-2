From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joycond: init at unstable-2021-03-27
Date: Mon, 22 Mar 2021 00:04:56 +0000
Message-ID: <107099.rc598360990@nixpkgs.nixlore.dev>
In-Reply-To: <107099.patch.b47a5fd5448c@nixpkgs.nixlore.dev>
References: <107099@nixpkgs.nixlore.dev> <107099.patch.b47a5fd5448c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107099#discussion_r598360990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/joycond/default.nix b/pkgs/os-specific/linux/joycond/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, libevdev, udev }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "joycond-unstable";
> +  version = "2020-11-05";

```suggestion
  pname = "joycond";
  version = "unstable-2020-11-05";
```
