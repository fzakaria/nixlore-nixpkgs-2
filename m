From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: init at 1.0.0
Date: Mon, 12 Jun 2023 03:38:51 +0000
Message-ID: <236675.rc1226051425@nixpkgs.nixlore.dev>
In-Reply-To: <236675.rc1225996269@nixpkgs.nixlore.dev>
References: <236675@nixpkgs.nixlore.dev> <236675.rc1225996269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236675#discussion_r1226051425
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  CXXFLAGS = "-include ${nix.dev}/include/nix/config.h";
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    dirs=(store var var/nix var/log/nix etc home)
> +
> +    for dir in $dirs; do

https://github.com/NixOS/nixpkgs/pull/236675/commits/e9c0a156af316722a9ac63f16c4e450773a5cc2b
