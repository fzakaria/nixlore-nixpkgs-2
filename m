From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sensu-go-backend: 6.4.1 -> 6.4.3
Date: Wed, 15 Sep 2021 08:39:59 +0000
Message-ID: <137915.rc708969716@nixpkgs.nixlore.dev>
In-Reply-To: <137915.patch.fd017a7faec0@nixpkgs.nixlore.dev>
References: <137915@nixpkgs.nixlore.dev> <137915.patch.fd017a7faec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137915#discussion_r708969716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/sensu-go/default.nix b/pkgs/servers/monitoring/sensu-go/default.nix
> @@ -4,14 +4,14 @@ let
>    generic = { subPackages, pname, postInstall ? "" }:
>      buildGoModule rec {
>        inherit pname;
> -      version = "6.4.1";
> +      version = "6.4.3";
>        shortRev = "3a1ac58"; # for internal version info

This needs an update.
