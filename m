From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifcfg: init at 0.23
Date: Mon, 05 Sep 2022 09:52:20 +0000
Message-ID: <164515.rc962718859@nixpkgs.nixlore.dev>
In-Reply-To: <164515.patch.da56430378f8@nixpkgs.nixlore.dev>
References: <164515@nixpkgs.nixlore.dev> <164515.patch.da56430378f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164515#discussion_r962718859
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcfg/default.nix b/pkgs/development/python-modules/ifcfg/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "2960e94e197092877309905dbe18a297c48585f88007be265e0593adae640cd1";
> +  };
> +
> +  propagatedBuildInputs = [
> +    iproute2
> +  ];
> +
> +  doCheck = false;

Please try to run tests as they are available at https://github.com/ftao/python-ifcfg/tree/master/tests
