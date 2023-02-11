From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add fastai
Date: Sat, 11 Feb 2023 17:29:03 +0000
Message-ID: <215614.rc1103668266@nixpkgs.nixlore.dev>
In-Reply-To: <215614.patch.cdd01b988d3d@nixpkgs.nixlore.dev>
References: <215614@nixpkgs.nixlore.dev> <215614.patch.cdd01b988d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215614#discussion_r1103668266
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbdev/default.nix b/pkgs/development/python-modules/nbdev/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/fastai/nbdev";
> +    description = "Create delightful software with Jupyter Notebooks";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ rxiao ];
> +  };
> +

The extra blank line after `meta` isn't necessary.
