From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 22.0.2 -> 22.0.5
Date: Wed, 01 Jun 2022 00:28:03 +0000
Message-ID: <175013.rc886229039@nixpkgs.nixlore.dev>
In-Reply-To: <175013.rc884203043@nixpkgs.nixlore.dev>
References: <175013@nixpkgs.nixlore.dev> <175013.rc884203043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175013#discussion_r886229039
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
> @@ -23,16 +23,16 @@
> [...]
>      repo = "dbeaver";
>      rev = version;
> -    sha256 = "sha256-3tIxHw4734ggIUDjZO2EGIMbyPNP3yvy9QgnMLw+/fc=";
> +    sha256 = "sha256-P+t1wtMTVKbfEXCFuz8zPNy3z4YysJRyOvTxiDFlp2c=";
>    };
>  
> -  mvnSha256 = "os3eb+In8XreHwdZMacXafIVgOAeSSfCIkO5pwaO6MI=";
> +  mvnSha256 = "sha256-veclFlzLhTU+nT360qxRNut+yEi2dfTBxdQASyRMqhI=";

Yes, build is failing. Fixed in https://github.com/RohanHart/nixpkgs/commit/04dd160e186a0edccaf06f32200922e0853ecfd7
