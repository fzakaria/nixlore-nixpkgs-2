From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kexec-tools: 2.0.20 -> 2.0.22
Date: Tue, 26 Oct 2021 20:24:07 +0000
Message-ID: <141025.rc736890901@nixpkgs.nixlore.dev>
In-Reply-To: <141025.patch.4711d9ecf7ee@nixpkgs.nixlore.dev>
References: <141025@nixpkgs.nixlore.dev> <141025.patch.4711d9ecf7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141025#discussion_r736890901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kexec-tools/default.nix b/pkgs/os-specific/linux/kexec-tools/default.nix
> @@ -21,23 +21,6 @@ stdenv.mkDerivation rec {
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>    buildInputs = [ zlib ];
>  
> -  patches = [
> -    # fix build on i686
> -    # See: https://src.fedoraproject.org/rpms/kexec-tools/c/cb1e5463b5298b064e9b6c86ad6fe3505fec9298
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
