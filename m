From: "tesq0" <tesq0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lepton-eda: init at 1.9.13-20201211
Date: Thu, 05 Aug 2021 11:43:03 +0000
Message-ID: <109552.rc683376117@nixpkgs.nixlore.dev>
In-Reply-To: <109552.rc558981609@nixpkgs.nixlore.dev>
References: <109552@nixpkgs.nixlore.dev> <109552.rc558981609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109552#discussion_r683376117
X-GitHub-Login: tesq0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkextra/default.nix b/pkgs/development/libraries/gtkextra/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/project/gtkextra/${minorVersion}/${pname}-${version}.tar.gz";
> +    sha256 = "1mpihbyzhv3ymfim93l9xnxmzhwyqdba5xb4rdn5vggdg25766v5";
> +  };
> +
> +  preConfigure = ''

yep it works
