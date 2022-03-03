From: "vbrandl" <vbrandl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 0.1.0
Date: Thu, 03 Mar 2022 15:45:18 +0000
Message-ID: <151479.rc818787588@nixpkgs.nixlore.dev>
In-Reply-To: <151479.rc816986412@nixpkgs.nixlore.dev>
References: <151479@nixpkgs.nixlore.dev> <151479.rc816986412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151479#discussion_r818787588
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
> @@ -0,0 +1,39 @@
> +{ pkgs, lib, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "psst";
> +  version = "0.1.0";

Done in eaef603fcf50d5d929cb43542e6b5744e0faa413.

Also merged the current master to fix the merge conflict.
