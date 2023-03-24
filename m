From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyleds: init at unstable-2021-04-08
Date: Fri, 24 Mar 2023 14:16:25 +0000
Message-ID: <222744.rc1147640701@nixpkgs.nixlore.dev>
In-Reply-To: <222744.rc1147578196@nixpkgs.nixlore.dev>
References: <222744@nixpkgs.nixlore.dev> <222744.rc1147578196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222744#discussion_r1147640701
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keyleds/default.nix b/pkgs/applications/misc/keyleds/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "keyleds";
> +  version = "2022-07-03";
> +
> +  src = fetchFromGitHub {
> +    owner = "NicBOMB";

https://github.com/keyleds/keyleds/compare/master...NicBOMB:keyleds:master
