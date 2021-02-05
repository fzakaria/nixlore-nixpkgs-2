From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nunavut: 0.6.2 -> 1.0.1
Date: Fri, 05 Feb 2021 20:16:47 +0000
Message-ID: <112072.rc571225693@nixpkgs.nixlore.dev>
In-Reply-To: <112072.patch.271345235b97@nixpkgs.nixlore.dev>
References: <112072@nixpkgs.nixlore.dev> <112072.patch.271345235b97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112072#discussion_r571225693
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydsdl/default.nix b/pkgs/development/python-modules/pydsdl/default.nix
> @@ -2,25 +2,26 @@
> [...]
>      rev = version;
> -    sha256 = "03kbpzdrjzj5vpgz5rhc110pm1axdn3ynv88b42zq6iyab4k8k1x";
> +    sha256 = "1hmmc4sg6dckbx2ghcjpi74yprapa6lkxxzy0h446mvyngp0kwfv";
>    };
>  
> -  propagatedBuildInputs = [
> -  ];
> +  propagatedBuildInputs = [ ];

Remove this please.
