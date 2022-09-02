From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovmfvartool: init at unstable-2021-06-16
Date: Fri, 02 Sep 2022 12:11:56 +0000
Message-ID: <189216.rc961612296@nixpkgs.nixlore.dev>
In-Reply-To: <189216.patch.22bedaa70914@nixpkgs.nixlore.dev>
References: <189216@nixpkgs.nixlore.dev> <189216.patch.22bedaa70914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189216#discussion_r961612296
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ovmfvartool/default.nix b/pkgs/applications/virtualization/ovmfvartool/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenvNoCC, fetchFromGitHub, python3 }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  name = "ovmfvartool";

I'm sorry. Should have been `pname` instead of `name`. (To be fixed on a new PR now.)
