From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dap: init at 3.10
Date: Fri, 19 Feb 2021 13:08:42 +0000
Message-ID: <113681.rc579172057@nixpkgs.nixlore.dev>
In-Reply-To: <113681.patch.111256a480e9@nixpkgs.nixlore.dev>
References: <113681@nixpkgs.nixlore.dev> <113681.patch.111256a480e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113681#discussion_r579172057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/dap/default.nix b/pkgs/applications/science/math/dap/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "3.10";
> +
> +  src = fetchurl {
> +    url = "https://ftp.gnu.org/gnu/${pname}/${pname}-${version}.tar.gz";
> +    sha256 = "Bk5sty/438jLb1PpurMQ5OqMbr6JqUuuQjcg2bejh2Y=";
> +  };
> +
> +  hardeningDisable = [ "all" ];

Please disable which hardenings should not be used instead of disabling all.
