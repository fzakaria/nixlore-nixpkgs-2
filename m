From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookletimposer: add new package
Date: Sat, 18 Jun 2022 06:31:29 +0000
Message-ID: <176272.rc900705532@nixpkgs.nixlore.dev>
In-Reply-To: <176272.rc889599992@nixpkgs.nixlore.dev>
References: <176272@nixpkgs.nixlore.dev> <176272.rc889599992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176272#discussion_r900705532
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/bookletimposer/default.nix b/pkgs/applications/office/bookletimposer/default.nix
> @@ -0,0 +1,38 @@
> +{ pkgs ? import <nixpkgs> {} }:
> +with pkgs;

Right. (for the record `distutils_extra, pypdf2, pygobject3` were actually part of pythonPackages so didn't need to be explicitely mentioned)

This is a forgotten cleanup from when I started with a default.nix outside of nixpkgs.
