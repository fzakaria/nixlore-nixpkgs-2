From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 22.0.2 -> 22.0.5
Date: Sun, 29 May 2022 03:03:54 +0000
Message-ID: <175013.rc884203043@nixpkgs.nixlore.dev>
In-Reply-To: <175013.patch.8ec1f3a06f16@nixpkgs.nixlore.dev>
References: <175013@nixpkgs.nixlore.dev> <175013.patch.8ec1f3a06f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175013#discussion_r884203043
X-GitHub-Login: bobby285271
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

Did not test, maybe we need to remove the `sha256-` prefix:

https://github.com/NixOS/nixpkgs/blob/e8c877928079af54bf30782f453b59b0c3b188f2/pkgs/development/java-modules/maven-fod.nix#L10-L11

https://github.com/NixOS/nixpkgs/blob/e8c877928079af54bf30782f453b59b0c3b188f2/pkgs/development/java-modules/maven-fod.nix#L45
