From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Redox OS as a target
Date: Tue, 21 Jul 2020 19:52:23 +0000
Message-ID: <93568.rc458349042@nixpkgs.nixlore.dev>
In-Reply-To: <93568.rc457801790@nixpkgs.nixlore.dev>
References: <93568@nixpkgs.nixlore.dev> <93568.rc457801790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93568#discussion_r458349042
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/relibc/default.nix b/pkgs/development/libraries/relibc/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenvNoCC, buildPackages, fetchurl }:
> +
> +stdenvNoCC.mkDerivation {
> +  name = "binary-relibc-latest";
> +
> +  # snapshot of https://static.redox-os.org/toolchain/x86_64-unknown-redox/relibc-install.tar.gz
> +  src = fetchTarball {

> fetchipfs requires a locally running ipfs daemon

At least I'm fairly certain. I'll continue to try to figure out what's going on, then I'll open an issue.

In the meantime, though, I don't think fetchipfs issues should block this PR
