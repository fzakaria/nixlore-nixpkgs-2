From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poweralertd: init at 0.1.0
Date: Tue, 16 Mar 2021 22:49:12 +0000
Message-ID: <105165.rc595592858@nixpkgs.nixlore.dev>
In-Reply-To: <105165.patch.df63ee8dcf39@nixpkgs.nixlore.dev>
References: <105165@nixpkgs.nixlore.dev> <105165.patch.df63ee8dcf39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105165#discussion_r595592858
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/poweralertd/default.nix b/pkgs/tools/misc/poweralertd/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "poweralertd";
> +  version = "0.1.0";
> +
> +  outputs = [ "out" "man" ];
> +
> +  src = fetchurl {
> +    url = "https://git.sr.ht/~kennylevinsen/poweralertd/archive/${version}.tar.gz";
> +    sha256 = "11b0lgrp7kyysvc8gh8w37ydig74j2bg0y885ir73w3pym6sy65a";

Can you switch to fetchFromSourcehut https://github.com/NixOS/nixpkgs/pull/102225?
