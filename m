From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alerta: move to all-packages.nix and use buildPythonApplication
Date: Mon, 08 Feb 2021 15:19:15 +0000
Message-ID: <112125.rc572129488@nixpkgs.nixlore.dev>
In-Reply-To: <112125.rc571946758@nixpkgs.nixlore.dev>
References: <112125@nixpkgs.nixlore.dev> <112125.rc571946758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112125#discussion_r572129488
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/alerta/client.nix b/pkgs/servers/monitoring/alerta/client.nix
> @@ -0,0 +1,27 @@
> [...]
> +  doCheck = false;
> +
> +  disabled = python3.pkgs.pythonOlder "3.6";
> +
> +  meta = with lib; {
> +    homepage = "https://alerta.io";
> +    description = "Alerta Monitoring System command-line interface";
> +    license = licenses.asl20;

I might fix other people's packages if I notice they're broken, but I don't want to be responsible for stuff I don't use.
