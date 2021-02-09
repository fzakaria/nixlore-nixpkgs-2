From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus flow exporter
Date: Tue, 09 Feb 2021 13:25:57 +0000
Message-ID: <112442.rc572880845@nixpkgs.nixlore.dev>
In-Reply-To: <112442.rc572859084@nixpkgs.nixlore.dev>
References: <112442@nixpkgs.nixlore.dev> <112442.rc572859084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112442#discussion_r572880845
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/flow-exporter.nix b/pkgs/servers/monitoring/prometheus/flow-exporter.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoModule, fetchFromGitHub, lib }:
> +
> +buildGoModule rec {
> +  pname = "flow-exporter";
> +  version = "1.1.1";
> +  rev = "v${version}";

Seems Im wrong in this place, will remove
