From: "j-brn" <j-brn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] looking-glass-client/kvmfr: B5.0.1 -> B6
Date: Mon, 23 Jan 2023 23:20:36 +0000
Message-ID: <207033.rc1084671402@nixpkgs.nixlore.dev>
In-Reply-To: <207033.rc1084656546@nixpkgs.nixlore.dev>
References: <207033@nixpkgs.nixlore.dev> <207033.rc1084656546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207033#discussion_r1084671402
X-GitHub-Login: j-brn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kvmfr/default.nix b/pkgs/os-specific/linux/kvmfr/default.nix
> @@ -9,19 +9,6 @@ stdenv.mkDerivation rec {
>    hardeningDisable = [ "pic" "format" ];
>    nativeBuildInputs = kernel.moduleBuildDependencies;
>  
> -  patches = lib.optional (kernel.kernelAtLeast "5.16") (fetchpatch {

done
