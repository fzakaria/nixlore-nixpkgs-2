From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmw: 0.46 -> 0.47
Date: Mon, 08 Nov 2021 18:36:19 +0000
Message-ID: <144798.rc744993262@nixpkgs.nixlore.dev>
In-Reply-To: <144798.patch.0d7268648eae@nixpkgs.nixlore.dev>
References: <144798@nixpkgs.nixlore.dev> <144798.patch.0d7268648eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144798#discussion_r744993262
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/collada-dom/default.nix b/pkgs/development/libraries/collada-dom/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, boost, libxml2, minizip, readline }:
> +
> +stdenv.mkDerivation {
> +  pname = "collada-dom";
> +  version = "rdiankov-2020-01-03";

```suggestion
  version = "unstable-2020-01-03";
```
