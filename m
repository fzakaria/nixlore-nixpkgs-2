From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] kdeApplications: Use latest qt515 by default
Date: Thu, 05 Nov 2020 11:38:35 +0000
Message-ID: <102347.rc517986118@nixpkgs.nixlore.dev>
In-Reply-To: <102347.rc517981896@nixpkgs.nixlore.dev>
References: <102347@nixpkgs.nixlore.dev> <102347.rc517981896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102347#discussion_r517986118
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kdiagram/default.nix b/pkgs/development/libraries/kdiagram/default.nix
> @@ -1,19 +1,18 @@
> [...]
> -in
> -
> -mkDerivation {
> -  inherit pname version;
> -  src = fetchurl {
> -    url = "https://download.kde.org/stable/${pname}/${version}/${pname}-${version}.tar.xz";
> -    sha256 = "sha256:1pgvf2q8b59hw0jg5ajmj5nrn4q8cgnifpvdd0fynk2ml6zym8k3";
> +  src = fetchFromGitLab {

The commit message of the unsquashed PR explains it - From some reason I couldn't find the latest git tag in that URL, maybe they forgot to push the tarball :man_shrugging: .
