From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: init at 0.1.7
Date: Tue, 15 Aug 2023 14:37:52 +0000
Message-ID: <248581.rc1294683909@nixpkgs.nixlore.dev>
In-Reply-To: <248581.patch.bd69aeb4ed15@nixpkgs.nixlore.dev>
References: <248581@nixpkgs.nixlore.dev> <248581.patch.bd69aeb4ed15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248581#discussion_r1294683909
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/veilid/default.nix b/pkgs/tools/networking/veilid/default.nix
> @@ -0,0 +1,55 @@
> +{ lib
> +, stdenv
> +, AppKit
> +, Security
> +, fetchFromGitLab
> +, rustPlatform
> +, protobuf

What is protobuf needed for? I made a dev flake for veilid and so far I've only needed capnproto
