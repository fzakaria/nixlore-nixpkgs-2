From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/systemd-credentials-tpm2: Add tests for systemd credentials
Date: Mon, 20 Feb 2023 21:24:11 +0000
Message-ID: <217254.rc1112329930@nixpkgs.nixlore.dev>
In-Reply-To: <217254.patch.e83babd4939e@nixpkgs.nixlore.dev>
References: <217254@nixpkgs.nixlore.dev> <217254.patch.e83babd4939e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217254#discussion_r1112329930
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-credentials-tpm2.nix b/nixos/tests/systemd-credentials-tpm2.nix
> @@ -0,0 +1,124 @@
> +import ./make-test-python.nix ({ lib, pkgs, system, ... }:
> +
> +let
> +  tpmSocketPath = "/tmp/swtpm-sock";
> +  tpmDeviceModels = {

@JJJollyjim would you be interested in backporting the aarch64 fixes into the other tpm-related tests? Maybe we can also move the Tpm class to a more central place, so less needs to be copypasted.
