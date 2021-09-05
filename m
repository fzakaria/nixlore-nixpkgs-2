From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intensity-normalization: init at 2.0.1
Date: Sun, 05 Sep 2021 18:09:45 +0000
Message-ID: <136487.rc702458291@nixpkgs.nixlore.dev>
In-Reply-To: <136487.rc702389431@nixpkgs.nixlore.dev>
References: <136487@nixpkgs.nixlore.dev> <136487.rc702389431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136487#discussion_r702458291
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intensity-normalization/default.nix b/pkgs/development/python-modules/intensity-normalization/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    numpy
> +    scikit-fuzzy
> +    scikitimage
> +    scikit-learn
> +    scipy
> +    statsmodels
> +  ];
> +

I've added this -- I wasn't aware this was now the standard for packages which have `doCheck = true` (I am aware of #133032 but once this is resolved it seems a bit unnecessary?).
