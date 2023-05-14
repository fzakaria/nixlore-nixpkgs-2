From: "nat-418" <nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mustache-tcl: init at 1.1.3.4
Date: Sun, 14 May 2023 06:40:13 +0000
Message-ID: <231351.rc1193084650@nixpkgs.nixlore.dev>
In-Reply-To: <231351.rc1193045554@nixpkgs.nixlore.dev>
References: <231351@nixpkgs.nixlore.dev> <231351.rc1193045554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231351#discussion_r1193084650
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mustache-tcl/default.nix b/pkgs/development/libraries/mustache-tcl/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, fetchzip, tcl, tcllib }:
> +
> +tcl.mkTclDerivation {
> +  pname = "mustache-tcl";
> +  version = "1.1.3.4";
> +
> +  src = fetchzip {
> +    url = "https://github.com/ianka/mustache.tcl/archive/refs/tags/v1.1.3.4.zip";

No reason, I will change to that if you want.
