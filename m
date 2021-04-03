From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-openldap-exporter: init at 2.1
Date: Sat, 03 Apr 2021 00:17:59 +0000
Message-ID: <118305.rc606526002@nixpkgs.nixlore.dev>
In-Reply-To: <118305.rc606274247@nixpkgs.nixlore.dev>
References: <118305@nixpkgs.nixlore.dev> <118305.rc606274247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118305#discussion_r606526002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/openldap-exporter.nix b/pkgs/servers/monitoring/prometheus/openldap-exporter.nix
> @@ -0,0 +1,28 @@
> +{ buildGoPackage, lib, fetchFromGitHub }:
> +
> +buildGoPackage rec {

As long as we don't generate a deps.nix it is whatever tbh.
