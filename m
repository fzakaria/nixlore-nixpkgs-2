From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kissat: init at 2.0.1
Date: Fri, 24 Sep 2021 08:13:16 +0000
Message-ID: <139294.rc715408505@nixpkgs.nixlore.dev>
In-Reply-To: <139294.patch.4de6574fb8d6@nixpkgs.nixlore.dev>
References: <139294@nixpkgs.nixlore.dev> <139294.patch.4de6574fb8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139294#discussion_r715408505
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/kissat/default.nix b/pkgs/applications/science/logic/kissat/default.nix
> @@ -0,0 +1,55 @@
> +{ lib, stdenv, fetchFromGitHub, drat-trim }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "kissat";
> +  version = "2.0.1-abfa45f";

Will `2.0.1` always point to this commit? If yes, maybe:
```suggestion
  version = "2.0.1";
```

(I cannot make my mind if https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming allows doing `2.0.1-abfa45f` or not)
