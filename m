From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:52:55 +0000
Message-ID: <108366.rc607379418@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.a26e088fcafb@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.a26e088fcafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607379418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/ubuntu-download-manager/default.nix b/pkgs/desktops/lomiri/ubuntu-download-manager/default.nix
> @@ -0,0 +1,42 @@
> +{ mkDerivation, lib, fetchFromGitHub
> +, cmake, cmake-extras, xvfb_run, dbus-test-runner
> +, qtbase, boost, glog, libnih
> +}:
> +
> +mkDerivation rec {
> +  pname = "ubuntu-download-manager-unstable";
> +  version = "2020-11-11";

```suggestion
  pname = "ubuntu-download-manager";
  version = "unstable-2020-11-11";
```
