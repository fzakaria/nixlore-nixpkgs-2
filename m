From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maccy: init at 0.28.0
Date: Fri, 03 Nov 2023 14:34:59 +0000
Message-ID: <242038.rc1381785497@nixpkgs.nixlore.dev>
In-Reply-To: <242038@nixpkgs.nixlore.dev>
References: <242038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242038#discussion_r1381785497
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/maccy/default.nix b/pkgs/applications/misc/maccy/default.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, stdenvNoCC
> +, fetchurl
> +, unzip
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "maccy";
> +  version = "0.26.5";

0.28.0 has been released by now
