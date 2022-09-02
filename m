From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf-language-server: init at unstable-2022-08-19
Date: Fri, 02 Sep 2022 14:30:21 +0000
Message-ID: <189307.rc961746228@nixpkgs.nixlore.dev>
In-Reply-To: <189307.rc961285893@nixpkgs.nixlore.dev>
References: <189307@nixpkgs.nixlore.dev> <189307.rc961285893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189307#discussion_r961746228
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buf-language-server/default.nix b/pkgs/development/tools/buf-language-server/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "buf-language-server";
> +  version = "unstable-2022-09-01";

ahh, thanks for this link.
