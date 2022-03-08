From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Tue, 08 Mar 2022 21:44:16 +0000
Message-ID: <163352.rc822097815@nixpkgs.nixlore.dev>
In-Reply-To: <163352.rc821969294@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.rc821969294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r822097815
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    url = "https://aur.archlinux.org/irpf.git/";
> +    rev = "dc76a6366de72e236c91986a4c2a467d2472749f";
> +    sha256 = "1hql5ljwq8g9h0kbgpfyss7mcmp58pzvjs5dydxcs39lxcnf972c";
> +  };
> +in
> +stdenvNoCC.mkDerivation rec {
> +  pname = "irpf";
> +  version = "2.22.1.0";

https://downloadirpf.receita.fazenda.gov.br/irpf/2022/irpf/arquivos/IRPF2022-1.0.zip

When i initially commented, I was getting a server not found error, so I assumed maybe they only allow downloads if its from brazil.

But now its working, (either my internet or the site was temporarily down)
