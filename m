From: "davidwilemski" <davidwilemski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] csv-diff: init at 1.1
Date: Wed, 12 Jan 2022 03:42:02 +0000
Message-ID: <154099.rc782687816@nixpkgs.nixlore.dev>
In-Reply-To: <154099.rc781760663@nixpkgs.nixlore.dev>
References: <154099@nixpkgs.nixlore.dev> <154099.rc781760663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154099#discussion_r782687816
X-GitHub-Login: davidwilemski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dictdiffer/default.nix b/pkgs/development/python-modules/dictdiffer/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pytest-isort
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/inveniosoftware/dictdiffer";
> +    description = "A helper module that helps you to diff and patch dictionaries";
> +    license = licenses.mit;
> +    maintainers = [ ];

Added myself as a maintainer (and to the maintainers file) 👍
