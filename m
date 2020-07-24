From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add buildFontPackage with test
Date: Fri, 24 Jul 2020 20:37:17 +0000
Message-ID: <93533.rc460276234@nixpkgs.nixlore.dev>
In-Reply-To: <93533.rc460261106@nixpkgs.nixlore.dev>
References: <93533@nixpkgs.nixlore.dev> <93533.rc460261106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93533#discussion_r460276234
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/generic/default.nix b/pkgs/data/fonts/generic/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, ... } @ args:
> +
> +stdenv.mkDerivation ( args // {
> +  pname = "${lib.getName args}";
> +  version = lib.getVersion args;
> +
> +  buildInputs = buildInputs;
> +  nativeBuildInputs = nativeBuildInputs;

right. 

can you say anything on how to generalize the test and remove `_3270font` from https://github.com/NixOS/nixpkgs/pull/93533/files#diff-ed55ece2fe82ed6a0c2814164e107ae0R5
