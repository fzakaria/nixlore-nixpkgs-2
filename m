From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:53:30 +0000
Message-ID: <108366.rc607379601@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.b2652a6f6413@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.b2652a6f6413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607379601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/trust-store/default.nix b/pkgs/desktops/lomiri/trust-store/default.nix
> @@ -0,0 +1,38 @@
> +{ mkDerivation, lib, fetchFromGitHub
> +, cmake, cmake-extras, gtest, gmock, properties-cpp
> +, qtbase, qtdeclarative, boost, mir_1, glog, process-cpp, dbus-cpp, libapparmor, dbus
> +}:
> +
> +mkDerivation rec {
> +  pname = "trust-store-unstable";
> +  version = "2020-10-08";

```suggestion
  pname = "trust-store";
  version = "unstable-2020-10-08";
```
