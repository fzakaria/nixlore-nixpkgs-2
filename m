From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Fri, 14 Jul 2023 11:36:23 +0000
Message-ID: <242681.rc1263632982@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1263433507@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1263433507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1263632982
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/gi-crystal/default.nix b/pkgs/applications/misc/collision/gi-crystal/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +crystal.buildCrystalPackage rec {
> +  pname = "gi-crystal";
> +  version = "0.16.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hugopl";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";

@NobbZ I wasn't aware of that! Good to know.

If there are inconsistencies, please ignore this feedback and keep it as it was, it's fine.
