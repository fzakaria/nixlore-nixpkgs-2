From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swtpm: ensure tests run
Date: Sat, 18 Sep 2021 16:37:20 +0000
Message-ID: <138034.rc711612107@nixpkgs.nixlore.dev>
In-Reply-To: <138034.patch.77c02caa65b5@nixpkgs.nixlore.dev>
References: <138034@nixpkgs.nixlore.dev> <138034.patch.77c02caa65b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138034#discussion_r711612107
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/swtpm/default.nix b/pkgs/tools/security/swtpm/default.nix
> @@ -21,17 +24,17 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-7YzdwGAGECj7PhaCOf/dLSILPXqtbylCkN79vuFBw5Y=";
>    };
>  
> -  patches = [

you should keep the patch to allow doCheck = false; builds. For example, doCheck is set to false in crossCompilation.
