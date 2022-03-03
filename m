From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-11-12
Date: Thu, 03 Mar 2022 01:36:25 +0000
Message-ID: <162522.rc818243042@nixpkgs.nixlore.dev>
In-Reply-To: <162522.patch.2b0cf6d5d42d@nixpkgs.nixlore.dev>
References: <162522@nixpkgs.nixlore.dev> <162522.patch.2b0cf6d5d42d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162522#discussion_r818243042
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kakoune-cr/default.nix b/pkgs/tools/misc/kakoune-cr/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +in
> +crystal.buildCrystalPackage rec {
> +  pname = "kakoune.cr";
> +  version = "unstable-2021-11-12";
> +
> +  src = fetchFromGitHub {
> +    repo = "kakoune.cr";
> +    owner = "alexherbo2";

By convention, owner comes before repo.
