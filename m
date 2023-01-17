From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry-plugin-up: init at 0.2.1
Date: Tue, 17 Jan 2023 12:48:04 +0000
Message-ID: <211231.rc1072166364@nixpkgs.nixlore.dev>
In-Reply-To: <211231.r1251491340@nixpkgs.nixlore.dev>
References: <211231@nixpkgs.nixlore.dev> <211231.r1251491340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211231#discussion_r1072166364
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry-plugin-up/default.nix b/pkgs/tools/package-management/poetry-plugin-up/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +
> +let
> +  python = python3;
> +in
> +python.pkgs.buildPythonPackage rec {
> +  pname = "poetry-plugin-up";
> +  version = "0.2.1";

format after version, please
