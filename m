From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 253.3 -> 253.5
Date: Sat, 03 Jun 2023 08:54:58 +0000
Message-ID: <229610.rc1215355482@nixpkgs.nixlore.dev>
In-Reply-To: <229610.rc1214850468@nixpkgs.nixlore.dev>
References: <229610@nixpkgs.nixlore.dev> <229610.rc1214850468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229610#discussion_r1215355482
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -174,23 +174,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ./0012-systemd-shutdown-execute-scripts-in-etc-systemd-syst.patch
> +    ./0013-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
> +    ./0014-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
> +    ./0015-pkg-config-derive-prefix-from-prefix.patch
> +    ./0016-inherit-systemd-environment-when-calling-generators.patch
> +    ./0017-core-don-t-taint-on-unmerged-usr.patch
> +    ./0018-tpm2_context_init-fix-driver-name-checking.patch
> +    ./0020-bootctl-also-print-efi-files-not-owned-by-systemd-in.patch

The patch didn't cleanly apply. I had to modify it. Renamed it now
