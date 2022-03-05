From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 05 Mar 2022 18:38:51 +0000
Message-ID: <162624.rc820135640@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.313b1dc9d02e@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.313b1dc9d02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r820135640
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
> @@ -0,0 +1,91 @@
> +{ lib, pkgs, applyPatches, fetchFromGitHub, python3, plugins }:
> +
> +let
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +      django = super.django_3;

Django 3 is the default version for the foreseeable future.
