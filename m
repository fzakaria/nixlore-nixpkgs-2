From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-lightning: add missing torchmetrics dependency
Date: Thu, 12 May 2022 14:55:53 +0000
Message-ID: <172300.rc871485232@nixpkgs.nixlore.dev>
In-Reply-To: <172300.rc871338012@nixpkgs.nixlore.dev>
References: <172300@nixpkgs.nixlore.dev> <172300.rc871338012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172300#discussion_r871485232
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    py-deprecate
> +  ];
> +
> +  # Let the user bring their own instance
> +  buildInputs = [
> +    packaging

Hmm, I guess
