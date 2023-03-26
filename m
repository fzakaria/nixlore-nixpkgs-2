From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyleds: init at unstable-2021-04-08
Date: Sun, 26 Mar 2023 21:57:00 +0000
Message-ID: <222744.rc1148655021@nixpkgs.nixlore.dev>
In-Reply-To: <222744.rc1147578196@nixpkgs.nixlore.dev>
References: <222744@nixpkgs.nixlore.dev> <222744.rc1147578196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222744#discussion_r1148655021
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

Done, I only picked the change in [the open PR](https://github.com/keyleds/keyleds/pull/74).
It is the one that fixes the build.
