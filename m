From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] prometheus-knot-exporter: init at 2021-01-30; minor module improvements
Date: Sat, 06 Mar 2021 20:00:53 +0000
Message-ID: <115185.rc588924470@nixpkgs.nixlore.dev>
In-Reply-To: <115185.rc588379800@nixpkgs.nixlore.dev>
References: <115185@nixpkgs.nixlore.dev> <115185.rc588379800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115185#discussion_r588924470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/knot-exporter.nix b/pkgs/servers/monitoring/prometheus/knot-exporter.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, lib, python3 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "knot-exporter-unstable";
> +  version = "2020-01-30";

https://github.com/NixOS/nixpkgs/issues/68518#issuecomment-530555222

> - unstable variants of packages – should go to pname
> - main package but version obtained from VCS (because the latest release is too old and broken) – should go to version
