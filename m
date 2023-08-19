From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeDarwinBundle: use binary wrapper
Date: Sat, 19 Aug 2023 02:20:36 +0000
Message-ID: <249268.rc1299014407@nixpkgs.nixlore.dev>
In-Reply-To: <249268.rc1295644421@nixpkgs.nixlore.dev>
References: <249268@nixpkgs.nixlore.dev> <249268.rc1295644421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249268#discussion_r1299014407
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix b/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix
> @@ -1,4 +1,4 @@
> -{ writeScriptBin, lib, ... }:
> +{ writeScriptBin, lib, makeBinaryWrapper, ... }:

Fixed :+1:
