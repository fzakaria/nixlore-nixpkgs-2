From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf-go: init at 1.26.0
Date: Sun, 25 Apr 2021 13:27:12 +0000
Message-ID: <120593.rc619816121@nixpkgs.nixlore.dev>
In-Reply-To: <120593.rc619815360@nixpkgs.nixlore.dev>
References: <120593@nixpkgs.nixlore.dev> <120593.rc619815360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120593#discussion_r619816121
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protobuf-go/default.nix b/pkgs/development/tools/protobuf-go/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "go-protobuf";

ups
