From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: init at 0.13.0
Date: Thu, 02 Sep 2021 08:03:19 +0000
Message-ID: <136103.rc700847258@nixpkgs.nixlore.dev>
In-Reply-To: <136103.rc698035881@nixpkgs.nixlore.dev>
References: <136103@nixpkgs.nixlore.dev> <136103.rc698035881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136103#discussion_r700847258
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/build2/default.nix b/pkgs/development/tools/build-managers/build2/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +let
> +  version = "0.13.0";
> +in
> +stdenv.mkDerivation {
> +  pname = "build2";
> +  inherit version;
> +
> +  src = fetchurl {

Here's my current WIP patch so you can see what I mean: https://github.com/r-burns/nixpkgs/commit/62ca29f96c3e5135c5dcba9ab222498683ea275a
