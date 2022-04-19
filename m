From: "Chili-Man" <Chili-Man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.8.1 -> 3.8.2
Date: Tue, 19 Apr 2022 02:51:37 +0000
Message-ID: <168515.rc852550674@nixpkgs.nixlore.dev>
In-Reply-To: <168515.rc852549912@nixpkgs.nixlore.dev>
References: <168515@nixpkgs.nixlore.dev> <168515.rc852549912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168515#discussion_r852550674
X-GitHub-Login: Chili-Man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-AjNrn46l9gVC7MtGF59QWv+l6qYn+jzopsZtM/2faXY=";
> +    sha256 = "sha256-lFAzp7ZxyMZAEO1cNFkEPLgTLEGa6azv36xiTIz4FZY=";
>    };
> -  vendorSha256 = "sha256-ffbp7J8XDxo/s79pjoiDVbft0pr/lJpuJuKiMpQwkT0=";
> +  vendorSha256 = "sha256-FLEydmR+UEZ80VYLxBU1ZdwpdLgTjUpqiMItnt9UuLY=";
>  
>    doCheck = false;

I'm not sure why, but that change was already pre-existing
