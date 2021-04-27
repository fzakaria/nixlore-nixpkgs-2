From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-pass: init at 1.2.0
Date: Tue, 27 Apr 2021 11:22:46 +0000
Message-ID: <120770.rc621114599@nixpkgs.nixlore.dev>
In-Reply-To: <120770.patch.0db1ac4ec26f@nixpkgs.nixlore.dev>
References: <120770@nixpkgs.nixlore.dev> <120770.patch.0db1ac4ec26f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120770#discussion_r621114599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/plasma-pass/default.nix b/pkgs/tools/security/plasma-pass/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, plasma-framework
> +, qt5 }:
> +
> +mkDerivation rec {
> +  pname = "plasma-pass";
> +  version = "1.2.0";
> +
> +  src = fetchgit {

Please use fetchFromGitLab.
