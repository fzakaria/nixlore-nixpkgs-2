From: "beezow" <beezow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifcfg: init at 0.23
Date: Sun, 18 Sep 2022 17:09:33 +0000
Message-ID: <164515.rc973749995@nixpkgs.nixlore.dev>
In-Reply-To: <164515.rc962718859@nixpkgs.nixlore.dev>
References: <164515@nixpkgs.nixlore.dev> <164515.rc962718859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164515#discussion_r973749995
X-GitHub-Login: beezow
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

I tried running the test, but was unable to get them to run properly.  I couldn't seem to get the `checkPhase` to run in the right directory(?).  In this last push you can see the `checkPhase` I tried.  [Here](https://github.com/ftao/python-ifcfg#development) describes how to run the test.
