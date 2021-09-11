From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Sat, 11 Sep 2021 10:36:21 +0000
Message-ID: <136489.rc706596024@nixpkgs.nixlore.dev>
In-Reply-To: <136489.patch.35de51aa26aa@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.patch.35de51aa26aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r706596024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/nim.section.md b/doc/languages-frameworks/nim.section.md
> @@ -0,0 +1,91 @@
> [...]
> +
> +nimPackages.buildNimPackage rec {
> +  pname = "hottext";
> +  version = "1.4";
> +
> +  nimBinOnly = true;
> +
> +  src = fetchurl {

This should use fetchFromSourceHut.
