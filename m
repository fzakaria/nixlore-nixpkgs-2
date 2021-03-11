From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-containerregistry: init at 0.4.1
Date: Thu, 11 Mar 2021 02:23:59 +0000
Message-ID: <115875.rc592020660@nixpkgs.nixlore.dev>
In-Reply-To: <115875.patch.d75cfddd1397@nixpkgs.nixlore.dev>
References: <115875@nixpkgs.nixlore.dev> <115875.patch.d75cfddd1397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115875#discussion_r592020660
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-containerregistry/default.nix b/pkgs/development/tools/go-containerregistry/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, buildGoModule, fetchFromGitHub, subPackages ? [ "cmd/crane" "cmd/gcrane" ] }:

is there a preferred way to parameterize `subPackages`?
