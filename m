From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.prometheus-client: enable tests
Date: Sun, 04 Jul 2021 01:29:20 +0000
Message-ID: <126463.rc663430625@nixpkgs.nixlore.dev>
In-Reply-To: <126463.patch.508bb7f42e73@nixpkgs.nixlore.dev>
References: <126463@nixpkgs.nixlore.dev> <126463.patch.508bb7f42e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126463#discussion_r663430625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-client/default.nix b/pkgs/development/python-modules/prometheus-client/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "prometheus_client" ];
> +
> +  meta = with lib; {
> +    description = "Prometheus instrumentation library for Python applications";
> +    homepage = "https://github.com/prometheus/client_python";
> +    license = licenses.asl20;

Missing maintainer.
