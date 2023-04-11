From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpu_rec: init at unstable-2021-06-21
Date: Tue, 11 Apr 2023 23:59:25 +0000
Message-ID: <223942.rc1163435973@nixpkgs.nixlore.dev>
In-Reply-To: <223942.rc1159229137@nixpkgs.nixlore.dev>
References: <223942@nixpkgs.nixlore.dev> <223942.rc1159229137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223942#discussion_r1163435973
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cpu_rec/default.nix b/pkgs/tools/security/cpu_rec/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, python3Packages, fetchFromGitHub }:
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "cpu_rec";
> +  version = "unstable-2021-06-21";

This is my fault. I didn't notice that the manual has been changed. Please ignore it.
