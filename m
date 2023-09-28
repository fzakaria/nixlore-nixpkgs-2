From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: enable path guiding support; openpgl: init at 0.5.0
Date: Thu, 28 Sep 2023 20:45:16 +0000
Message-ID: <256760.rc1340649317@nixpkgs.nixlore.dev>
In-Reply-To: <256760.rc1338793036@nixpkgs.nixlore.dev>
References: <256760@nixpkgs.nixlore.dev> <256760.rc1338793036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256760#discussion_r1340649317
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openpgl/package.nix b/pkgs/by-name/op/openpgl/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +, cmake
> +, fetchFromGitHub
> +, ninja
> +, stdenv
> +, tbb
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

do you have numbers to back this up? unless there's a tangible advantage `rec` is strictly inferior, which is why the fix-style of mkDerivation was introduced in the first place
