From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.thorlabspm100: init at 1.2.2
Date: Thu, 29 Jun 2023 09:52:37 +0000
Message-ID: <240501.rc1246405763@nixpkgs.nixlore.dev>
In-Reply-To: <240501.patch.067aec55893b@nixpkgs.nixlore.dev>
References: <240501@nixpkgs.nixlore.dev> <240501.patch.067aec55893b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240501#discussion_r1246405763
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thorlabspm100/default.nix b/pkgs/development/python-modules/thorlabspm100/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    setuptools-scm
> +    pytest-runner
> +  ];
> +
> +  meta = with lib; {
> +    description = "Interface to the PM100A/D power meter from Thorlabs";
> +    homepage = "https://github.com/clade/ThorlabsPM100/";
> +    license = licenses.bsd1;

```suggestion
    license = licenses.bsd3;
```
The license only says "The BSD license", so details are unknown.
But it would not be bsd1.
I think bsd3 is better.
