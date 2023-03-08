From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CrystFEL: support aarch64-linux and HDF5 on Darwin
Date: Wed, 08 Mar 2023 07:58:33 +0000
Message-ID: <218968.rc1129080729@nixpkgs.nixlore.dev>
In-Reply-To: <218968.rc1128556871@nixpkgs.nixlore.dev>
References: <218968@nixpkgs.nixlore.dev> <218968.rc1128556871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218968#discussion_r1129080729
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -143,10 +137,10 @@ let
>      pname = "HDF5-External-Filter-Plugins";
>      version = "0.1.0";
>      src = fetchFromGitHub {
> -      owner = "nexusformat";
> +      owner = "spanezz";

See comment below.
