From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-containerregistry: init at 0.4.1
Date: Fri, 12 Mar 2021 01:05:26 +0000
Message-ID: <115875.rc592839189@nixpkgs.nixlore.dev>
In-Reply-To: <115875.rc592020660@nixpkgs.nixlore.dev>
References: <115875@nixpkgs.nixlore.dev> <115875.rc592020660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115875#discussion_r592839189
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-containerregistry/default.nix b/pkgs/development/tools/go-containerregistry/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, buildGoModule, fetchFromGitHub, subPackages ? [ "cmd/crane" "cmd/gcrane" ] }:

How does one override a `buildGoModule` expression then? For example, I will likely always want `subPackages = [ "cmd/crane" ]`.
