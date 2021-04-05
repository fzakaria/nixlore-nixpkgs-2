From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:49:10 +0000
Message-ID: <108366.rc607378136@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.357617a4001f@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.357617a4001f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607378136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/process-cpp/default.nix b/pkgs/development/libraries/process-cpp/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub
> +, cmake, cmake-extras, properties-cpp
> +, boost
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "process-cpp-unstable";
> +  version = "2018-04-18";

```suggestion
  pname = "process-cpp";
  version = "unstable-2018-04-18";
```
