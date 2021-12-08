From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Bibata cursors update
Date: Wed, 08 Dec 2021 00:59:39 +0000
Message-ID: <149496.rc764472888@nixpkgs.nixlore.dev>
In-Reply-To: <149496.rc764470698@nixpkgs.nixlore.dev>
References: <149496@nixpkgs.nixlore.dev> <149496.rc764470698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149496#discussion_r764472888
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickgen/default.nix b/pkgs/development/python-modules/clickgen/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "clickgen";
> +  version = "1.1.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "ful1e5";
> +    repo = "clickgen";

If @AdsonCicilioti wants to do this feel free, however I don't care too much about this change (as you said, this is a nitpick).
