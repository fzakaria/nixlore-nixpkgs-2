From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 250.4 -> 251.3
Date: Thu, 07 Jul 2022 06:54:30 +0000
Message-ID: <179681.rc915521423@nixpkgs.nixlore.dev>
In-Reply-To: <179681.patch.a14d1a2e7e8c@nixpkgs.nixlore.dev>
References: <179681@nixpkgs.nixlore.dev> <179681.patch.a14d1a2e7e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179681#discussion_r915521423
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -163,28 +163,13 @@ stdenv.mkDerivation {
> [...]
> +    ./0014-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
> +    ./0015-kmod-static-nodes.service-Update-ConditionFileNotEmp.patch
> +    ./0016-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
> +    ./0017-pkg-config-derive-prefix-from-prefix.patch
> +    ./0018-inherit-systemd-environment-when-calling-generators.patch
>    ] ++ lib.optional stdenv.hostPlatform.isMusl (
>      let
>        oe-core = fetchzip {

@alyssais are there already musl patches for this version of systemd?
