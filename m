From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: init at 0.2.6
Date: Tue, 20 Apr 2021 03:16:08 +0000
Message-ID: <119852.rc616313161@nixpkgs.nixlore.dev>
In-Reply-To: <119852.rc616139253@nixpkgs.nixlore.dev>
References: <119852@nixpkgs.nixlore.dev> <119852.rc616139253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119852#discussion_r616313161
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, rustPlatform, fetchFromGitHub, openssl, pkg-config, installShellFiles, enableCompletions ? stdenv.hostPlatform == stdenv.buildPlatform }:

Thanks for suggestion.  It is excellent to use the multi-line here, although the one-line style can pass for `nixpkg-fmt`.
