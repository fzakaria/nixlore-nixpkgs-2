From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Wed, 04 Oct 2023 07:23:43 +0000
Message-ID: <212119.rc1345317177@nixpkgs.nixlore.dev>
In-Reply-To: <212119.rc1343790214@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.rc1343790214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1345317177
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +, ...
> +}:
> +let
> +  bpftool =
> +    stdenv.mkDerivation {
> +      pname = "bpftool";
> +      version = "eunomia-edition-20230311";
> +      src = fetchFromGitHub {

It'd also be nice to describe a bit in a comment near the link to https://github.com/eunomia-bpf/eunomia-bpf/issues/183 , why is there a fork in the first place.
