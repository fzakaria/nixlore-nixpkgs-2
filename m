From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: support plugins
Date: Thu, 11 Feb 2021 01:18:36 +0000
Message-ID: <106901.rc574197141@nixpkgs.nixlore.dev>
In-Reply-To: <106901.rc573357523@nixpkgs.nixlore.dev>
References: <106901@nixpkgs.nixlore.dev> <106901.rc573357523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106901#discussion_r574197141
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/default.nix b/pkgs/applications/networking/cluster/helm/plugins/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +        set -x
> +        echo $out
> +        mkdir $out/plugin
> +        GLOBIGNORE="$out/plugin"
> +        mv $out/* $out/plugin
> +      '';
> +  };
> +

done
