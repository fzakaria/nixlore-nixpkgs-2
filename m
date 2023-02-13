From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add fastai
Date: Mon, 13 Feb 2023 19:59:15 +0000
Message-ID: <215614.rc1104958463@nixpkgs.nixlore.dev>
In-Reply-To: <215614.patch.e9be42072d49@nixpkgs.nixlore.dev>
References: <215614@nixpkgs.nixlore.dev> <215614.patch.e9be42072d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215614#discussion_r1104958463
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastai/default.nix b/pkgs/development/python-modules/fastai/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    fastprogress
> +    fastcore
> +    fastdownload
> +    torchvision
> +    torchvision

torchvision listed twice
