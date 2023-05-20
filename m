From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Sat, 20 May 2023 15:46:43 +0000
Message-ID: <231548.rc1199627703@nixpkgs.nixlore.dev>
In-Reply-To: <231548.rc1198314496@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev> <231548.rc1198314496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#discussion_r1199627703
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opencensus-ext-azure/default.nix b/pkgs/development/python-modules/opencensus-ext-azure/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  pythonImportsCheck = [ "opencensus.ext.azure" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/census-instrumentation/opencensus-python/tree/master/contrib/opencensus-ext-azure";
> +    description = "OpenCensus Azure Monitor Exporter";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

I'm OK with introducing myself as a maintainer for qcodes modules as I expect to use it in the lab for some time, but I'm not sure I'm the right person to be responsible for the dependencies I do not really know much about neither ever notice breaking...

@BillHuang2001, as a maintainer of the main opencensus package, would you like to take this one?
