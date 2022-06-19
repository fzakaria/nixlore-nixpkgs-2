From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpccm: init at 22.5.0
Date: Sun, 19 Jun 2022 19:07:38 +0000
Message-ID: <177669.rc901146033@nixpkgs.nixlore.dev>
In-Reply-To: <177669.patch.e731ced862f0@nixpkgs.nixlore.dev>
References: <177669@nixpkgs.nixlore.dev> <177669.patch.e731ced862f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177669#discussion_r901146033
X-GitHub-Login: AndersonTorres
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

That being said, add a suitable `badPlatforms`.
