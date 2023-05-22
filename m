From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Mon, 22 May 2023 07:00:14 +0000
Message-ID: <231548.rc1200048489@nixpkgs.nixlore.dev>
In-Reply-To: <231548.rc1198314496@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev> <231548.rc1198314496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#discussion_r1200048489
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

Sure, two maintainers who have no idea about the package are better then one ^^ Deal =)
