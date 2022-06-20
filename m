From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpccm: init at 22.5.0
Date: Mon, 20 Jun 2022 13:23:23 +0000
Message-ID: <177669.rc901658067@nixpkgs.nixlore.dev>
In-Reply-To: <177669.rc901146033@nixpkgs.nixlore.dev>
References: <177669@nixpkgs.nixlore.dev> <177669.rc901146033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177669#discussion_r901658067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hpccm/default.nix b/pkgs/development/python-modules/hpccm/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  pythonImportsCheck = [ "hpccm" ];
> +
> +  meta = with lib; {
> +    description = "HPC Container Maker";
> +    homepage = "https://github.com/NVIDIA/hpc-container-maker";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ atila ];

badPlatforms is more a hydra setting. I'd rather prefer a correct meta.platform
