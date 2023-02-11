From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add fastai
Date: Sat, 11 Feb 2023 17:28:20 +0000
Message-ID: <215614.rc1103668203@nixpkgs.nixlore.dev>
In-Reply-To: <215614.patch.e9be42072d49@nixpkgs.nixlore.dev>
References: <215614@nixpkgs.nixlore.dev> <215614.patch.e9be42072d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215614#discussion_r1103668203
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastai/default.nix b/pkgs/development/python-modules/fastai/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    scikit-learn
> +    scipy
> +    spacy
> +    pandas
> +    requests
> +  ];
> +
> +  # no real tests

It looks like the tests are run via `nbdev_test`; see `.github/workflows/main.yml`.  I'm not sure if it's feasible to run these in the build sandbox, though.
