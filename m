From: "0b11stan" <0b11stan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exegol: init at 4.3.1
Date: Sun, 24 Dec 2023 16:42:33 +0000
Message-ID: <259785.rc1435855125@nixpkgs.nixlore.dev>
In-Reply-To: <259785.rc1422301818@nixpkgs.nixlore.dev>
References: <259785@nixpkgs.nixlore.dev> <259785.rc1422301818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259785#discussion_r1435855125
X-GitHub-Login: 0b11stan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  fetchPypi,
> +  lib,
> +  python3,
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "Exegol";

Alright, thanks
