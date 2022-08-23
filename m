From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soundux: init at 0.2.7
Date: Tue, 23 Aug 2022 10:04:57 +0000
Message-ID: <185858.rc952414659@nixpkgs.nixlore.dev>
In-Reply-To: <185858.rc952382799@nixpkgs.nixlore.dev>
References: <185858@nixpkgs.nixlore.dev> <185858.rc952382799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185858#discussion_r952414659
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fancypp/default.nix b/pkgs/development/libraries/fancypp/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "fancypp";
> +  version = "2021-04-08";

Done.
