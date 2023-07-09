From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.effdet: init at 0.4.1
Date: Sun, 09 Jul 2023 02:43:44 +0000
Message-ID: <242386.rc1257400502@nixpkgs.nixlore.dev>
In-Reply-To: <242386.patch.fa210270e88a@nixpkgs.nixlore.dev>
References: <242386@nixpkgs.nixlore.dev> <242386.patch.fa210270e88a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242386#discussion_r1257400502
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/effdet/default.nix b/pkgs/development/python-modules/effdet/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "effdet" ];
> +
> +  meta = {
> +    description = "A PyTorch implementation of EfficientDet.";

Nit: The CONTRIBUTING guide asks that descriptions do not end in punctuation.
