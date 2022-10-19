From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvitop: init at 0.10.0
Date: Wed, 19 Oct 2022 14:15:58 +0000
Message-ID: <196733.rc999520934@nixpkgs.nixlore.dev>
In-Reply-To: <196733.rc999516711@nixpkgs.nixlore.dev>
References: <196733@nixpkgs.nixlore.dev> <196733.rc999516711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196733#discussion_r999520934
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvitop/default.nix b/pkgs/tools/system/nvitop/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    nvidia-ml-py
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "An interactive NVIDIA-GPU process viewer, the one-stop solution for GPU process management";
> +    homepage = src.meta.homepage;

Done !
