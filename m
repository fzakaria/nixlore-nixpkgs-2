From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dyndnsc: init at 0.5.1
Date: Wed, 02 Dec 2020 20:45:50 +0000
Message-ID: <105715.rc534469870@nixpkgs.nixlore.dev>
In-Reply-To: <105715.rc534435872@nixpkgs.nixlore.dev>
References: <105715@nixpkgs.nixlore.dev> <105715.rc534435872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105715#discussion_r534469870
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/dyndns/dyndnsc/default.nix b/pkgs/applications/networking/dyndns/dyndnsc/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    daemonocle
> +    dnspython
> +    netifaces
> +    requests
> +    setuptools
> +  ];
> +  checkInputs = with python3Packages; [ bottle pytest ];

TIL! I should read the manual more often.
