From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taxi: init at 6.1.1
Date: Mon, 27 Jun 2022 21:47:42 +0000
Message-ID: <179375.rc907825964@nixpkgs.nixlore.dev>
In-Reply-To: <179375.patch.55a75ebc4487@nixpkgs.nixlore.dev>
References: <179375@nixpkgs.nixlore.dev> <179375.patch.55a75ebc4487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179375#discussion_r907825964
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taxi/default.nix b/pkgs/development/python-modules/taxi/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    requests
> +    click
> +    setuptools
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/sephii/taxi/";
> +    description = "Taxi: timesheeting made easy";

```suggestion
    description = "Timesheeting made easy";
```
