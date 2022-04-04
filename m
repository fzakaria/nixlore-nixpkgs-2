From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartdns: 35 -> 36
Date: Mon, 04 Apr 2022 07:13:04 +0000
Message-ID: <167078.rc841427722@nixpkgs.nixlore.dev>
In-Reply-To: <167078.rc841386325@nixpkgs.nixlore.dev>
References: <167078@nixpkgs.nixlore.dev> <167078.rc841386325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167078#discussion_r841427722
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/smartdns/default.nix b/pkgs/tools/networking/smartdns/default.nix
> @@ -1,34 +1,32 @@
> -{ lib, stdenv, fetchFromGitHub, openssl }:
> +{ lib, stdenv, fetchFromGitHub, openssl, testVersion, smartdns }:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/trivial-builders.nix#L810

Currently there's no better way to do selfreferences (better ways are being worked on). if you'd like to learn more then I recommend checking out the pr that added testVersion
