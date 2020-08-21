From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-lightning: init at 0.8.5
Date: Fri, 21 Aug 2020 14:01:23 +0000
Message-ID: <95827.rc474717109@nixpkgs.nixlore.dev>
In-Reply-To: <95827.patch.fa712c971092@nixpkgs.nixlore.dev>
References: <95827@nixpkgs.nixlore.dev> <95827.patch.fa712c971092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95827#discussion_r474717109
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  pythonImportsCheck = [ "pytorch_lightning" ];
> +
> +  meta = with lib; {
> +    description = "Lightweight PyTorch wrapper for machine learning researchers";
> +    homepage = "https://pytorch-lightning.readthedocs.io";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.tbenst ];

```suggestion
    maintainers = with maintainers; [ tbenst ];
```
