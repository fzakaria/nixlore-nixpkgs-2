From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Tue, 25 Jul 2023 08:01:26 +0000
Message-ID: <238378.rc1273154350@nixpkgs.nixlore.dev>
In-Reply-To: <238378.rc1272414936@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.rc1272414936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1273154350
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omorfi/default.nix b/pkgs/development/python-modules/omorfi/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  sourceRoot = "source/src/python";
> +
> +  propagatedBuildInputs = [
> +    hfst
> +  ];
> +
> +  # Fixes some improper import paths

Those tests are already runnable in the `checkPhase` of `omorfi`
