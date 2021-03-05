From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] prometheus-knot-exporter: init at 2021-01-30; minor module improvements
Date: Fri, 05 Mar 2021 15:35:01 +0000
Message-ID: <115185.rc588392262@nixpkgs.nixlore.dev>
In-Reply-To: <115185.rc588379800@nixpkgs.nixlore.dev>
References: <115185@nixpkgs.nixlore.dev> <115185.rc588379800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115185#discussion_r588392262
X-GitHub-Login: Ma27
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

Even though that's pretty inconsistent, I think that `-unstable` on `pname` is preferred: #68518
