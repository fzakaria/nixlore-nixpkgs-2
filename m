From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-openldap-exporter: init at 2.1
Date: Fri, 02 Apr 2021 14:57:35 +0000
Message-ID: <118305.rc606274247@nixpkgs.nixlore.dev>
In-Reply-To: <118305.patch.4794829734ec@nixpkgs.nixlore.dev>
References: <118305@nixpkgs.nixlore.dev> <118305.patch.4794829734ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118305#discussion_r606274247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/openldap-exporter.nix b/pkgs/servers/monitoring/prometheus/openldap-exporter.nix
> @@ -0,0 +1,28 @@
> +{ buildGoPackage, lib, fetchFromGitHub }:
> +
> +buildGoPackage rec {

We could use buildGoModule instead.
