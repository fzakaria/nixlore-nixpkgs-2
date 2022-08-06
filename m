From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dvc-task: init at 0.1.2
Date: Sat, 06 Aug 2022 12:52:39 +0000
Message-ID: <185317.rc939525325@nixpkgs.nixlore.dev>
In-Reply-To: <185317.patch.1a6018b45aa0@nixpkgs.nixlore.dev>
References: <185317@nixpkgs.nixlore.dev> <185317.patch.1a6018b45aa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185317#discussion_r939525325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dvc-task/default.nix b/pkgs/development/python-modules/dvc-task/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    funcy
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.cfg \
> +      --replace "kombu>=5.3.0a1" "kombu~=5.2"
> +    substituteInPlace setup.cfg \
> +      --replace "celery>=5.3.0a1,<6" "celery~=5.2"

same here https://github.com/iterative/dvc-task/blob/main/setup.cfg#L26
