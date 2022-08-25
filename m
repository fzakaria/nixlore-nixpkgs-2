From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix cross compilation with libbpf enabled
Date: Thu, 25 Aug 2022 14:17:07 +0000
Message-ID: <188291.rc955027411@nixpkgs.nixlore.dev>
In-Reply-To: <188291.patch.767c3e5fa976@nixpkgs.nixlore.dev>
References: <188291@nixpkgs.nixlore.dev> <188291.patch.767c3e5fa976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188291#discussion_r955027411
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -209,6 +209,8 @@ stdenv.mkDerivation {
>        "'${stdenv.cc.bintools.targetPrefix}objcopy'"
>    '' + lib.optionalString withLibBPF ''
>      # BPF does not work with stack protector

This comment is now misplaced
