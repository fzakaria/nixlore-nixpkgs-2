From: "NelsonJeppesen" <NelsonJeppesen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty-themes: init at unstable-2022-01-01
Date: Thu, 06 Jan 2022 03:26:48 +0000
Message-ID: <153505.rc779276707@nixpkgs.nixlore.dev>
In-Reply-To: <153505.rc779054976@nixpkgs.nixlore.dev>
References: <153505@nixpkgs.nixlore.dev> <153505.rc779054976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153505#discussion_r779276707
X-GitHub-Login: NelsonJeppesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/kitty-themes/default.nix b/pkgs/misc/kitty-themes/default.nix
> @@ -0,0 +1,28 @@
> +{
> +  fetchFromGitHub, lib, stdenv
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "kitty-themes";
> +  version = "2021-01-01";

@Luflosi my apologies; updated
