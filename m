From: "rudolfvesely" <rudolfvesely@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serial-unit-testing: init at 0.2.4
Date: Mon, 25 Sep 2023 11:18:07 +0000
Message-ID: <257083.rc1335744630@nixpkgs.nixlore.dev>
In-Reply-To: <257083.rc1335691474@nixpkgs.nixlore.dev>
References: <257083@nixpkgs.nixlore.dev> <257083.rc1335691474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257083#discussion_r1335744630
X-GitHub-Login: rudolfvesely
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serial-unit-testing/package.nix b/pkgs/by-name/se/serial-unit-testing/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "serial-unit-testing";
> +  version = "0.2.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "markatk";
> +    repo = "serial-unit-testing";
> +    rev = version;

It worked for me `nix build --rebuild '.#legacyPackages.x86_64-linux.serial-unit-testing'` but you're right, the URL is wrong. Please try again.
