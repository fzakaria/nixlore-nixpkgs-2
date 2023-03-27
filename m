From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newcomputermodern: init at 4.4
Date: Mon, 27 Mar 2023 17:47:13 +0000
Message-ID: <223417.rc1149600155@nixpkgs.nixlore.dev>
In-Reply-To: <223417.rc1149591271@nixpkgs.nixlore.dev>
References: <223417@nixpkgs.nixlore.dev> <223417.rc1149591271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223417#discussion_r1149600155
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/newcomputermodern/default.nix b/pkgs/data/fonts/newcomputermodern/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenvNoCC, fetchzip }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "newcomputermodern";
> +  version = "4.4";
> +
> +  src = fetchzip {
> +    url = "https://mirrors.ctan.org/fonts/newcomputermodern.zip";

Excellent ! I didn't know that. I updated the PR.
