From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxmark3-rrg: update 4.16191 -> 4.16717
Date: Wed, 28 Jun 2023 01:04:09 +0000
Message-ID: <239919.rc1244536801@nixpkgs.nixlore.dev>
In-Reply-To: <239919.patch.c73ab25c0d8a@nixpkgs.nixlore.dev>
References: <239919@nixpkgs.nixlore.dev> <239919.patch.c73ab25c0d8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239919#discussion_r1244536801
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/proxmark3/proxmark3-rrg.nix b/pkgs/tools/security/proxmark3/proxmark3-rrg.nix
> @@ -24,13 +24,13 @@
>  assert withBlueshark -> stdenv.hostPlatform.isLinux;
>  stdenv.mkDerivation rec {
>    pname = "proxmark3-rrg";
> -  version = "4.16191";
> +  version = "4.4.16717";

Should be `"4.16717"`
