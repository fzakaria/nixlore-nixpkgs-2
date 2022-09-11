From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: convert patchPhase to postPatch
Date: Sun, 11 Sep 2022 19:20:22 +0000
Message-ID: <190790.rc967876063@nixpkgs.nixlore.dev>
In-Reply-To: <190790.r1103344404@nixpkgs.nixlore.dev>
References: <190790@nixpkgs.nixlore.dev> <190790.r1103344404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190790#discussion_r967876063
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
> @@ -17,5 +17,5 @@ stdenv.mkDerivation (args // {
>    installPhase = "cp -r . $out";
>    outputs = [ "out" ];
>    separateDebugInfo = false;
> -  phases = ["unpackPhase" "patchPhase" "installPhase"];
> +  phases = ["unpackPhase" "postPatch" "installPhase"];

Wrong.
