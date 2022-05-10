From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-lightning: add missing torchmetrics dependency
Date: Tue, 10 May 2022 09:47:14 +0000
Message-ID: <172300.rc869041395@nixpkgs.nixlore.dev>
In-Reply-To: <172300.rc869029009@nixpkgs.nixlore.dev>
References: <172300@nixpkgs.nixlore.dev> <172300.rc869029009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172300#discussion_r869041395
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  # Let the user bring their own instance
> +  buildInputs = [
> +    pytorch
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "PyTorchLightning";

Whoops, I had a bad rebase
