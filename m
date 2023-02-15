From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add fastai
Date: Wed, 15 Feb 2023 17:41:49 +0000
Message-ID: <215614.rc1107476670@nixpkgs.nixlore.dev>
In-Reply-To: <215614.rc1103668203@nixpkgs.nixlore.dev>
References: <215614@nixpkgs.nixlore.dev> <215614.rc1103668203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215614#discussion_r1107476670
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

I can have a go after this PR is merged.
