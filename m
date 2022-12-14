From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarml: init at unstable-2023-06-25
Date: Wed, 14 Dec 2022 14:21:59 +0000
Message-ID: <205407.rc1048530671@nixpkgs.nixlore.dev>
In-Reply-To: <205407.patch.26e7964ad124@nixpkgs.nixlore.dev>
References: <205407@nixpkgs.nixlore.dev> <205407.patch.26e7964ad124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205407#discussion_r1048530671
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lunarml/default.nix b/pkgs/development/compilers/lunarml/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, withExamples ? false
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  name = "lunarml";
> +  version = "unstable-2022-12-12";
> +
> +  src = fetchFromGitHub rec {

this does not need to be recursive neither
