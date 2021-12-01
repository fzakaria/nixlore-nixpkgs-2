From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafkactl: init at 1.23.1
Date: Wed, 01 Dec 2021 17:20:44 +0000
Message-ID: <148041.rc760402204@nixpkgs.nixlore.dev>
In-Reply-To: <148041.patch.2b936d9a0025@nixpkgs.nixlore.dev>
References: <148041@nixpkgs.nixlore.dev> <148041.patch.2b936d9a0025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148041#discussion_r760402204
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kafkactl/default.nix b/pkgs/development/tools/kafkactl/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +let
> +  owner = "deviceinsight";
> +in
> +  buildGoPackage rec {
> +    pname = "kafkactl";
> +    version = "1.20.1";

[1.23.1](https://github.com/deviceinsight/kafkactl/releases/tag/v1.23.1) is the latest release.
