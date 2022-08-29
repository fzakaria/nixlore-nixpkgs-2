From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagsuite: init at 1.80
Date: Mon, 29 Aug 2022 20:29:48 +0000
Message-ID: <188718.rc957768089@nixpkgs.nixlore.dev>
In-Reply-To: <188718.patch.428cdfb60904@nixpkgs.nixlore.dev>
References: <188718@nixpkgs.nixlore.dev> <188718.patch.428cdfb60904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188718#discussion_r957768089
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/pagsuite/default.nix b/pkgs/applications/science/math/pagsuite/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, scalp
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pagsuite";
> +  version = "1.80";
> +
> +  src = fetchzip {

Is there a reason to use `fetchzip` here and not `fetchFromGitLab`?
