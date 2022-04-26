From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: fix manual build
Date: Tue, 26 Apr 2022 12:09:01 +0000
Message-ID: <169196.rc858634954@nixpkgs.nixlore.dev>
In-Reply-To: <169196.patch.a6984c27a696@nixpkgs.nixlore.dev>
References: <169196@nixpkgs.nixlore.dev> <169196.patch.a6984c27a696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169196#discussion_r858634954
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -38,6 +38,11 @@ in
>          default = if pkgs.stdenv.hostPlatform.libc == "glibc"
>            then pkgs.stdenv.cc.libc.bin
>            else pkgs.glibc.bin;
> +        defaultText = literalExample ''

`literalExample` is deprecated, opened https://github.com/NixOS/nixpkgs/pull/170412
