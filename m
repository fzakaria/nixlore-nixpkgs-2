From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pandoc-include: init at 1.2.0
Date: Sat, 26 Mar 2022 23:11:00 +0000
Message-ID: <164552.rc835822676@nixpkgs.nixlore.dev>
In-Reply-To: <164552.patch.8d184980ea63@nixpkgs.nixlore.dev>
References: <164552@nixpkgs.nixlore.dev> <164552.patch.8d184980ea63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164552#discussion_r835822676
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pandoc-include/default.nix b/pkgs/tools/misc/pandoc-include/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ natsort panflute ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Pandoc filter to allow file and header includes.";

The convention is to *not* have a final period in the description.
