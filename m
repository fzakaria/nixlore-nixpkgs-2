From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] csv-diff: init at 1.1
Date: Tue, 11 Jan 2022 05:05:08 +0000
Message-ID: <154099.rc781760663@nixpkgs.nixlore.dev>
In-Reply-To: <154099.patch.c8e1167333e2@nixpkgs.nixlore.dev>
References: <154099@nixpkgs.nixlore.dev> <154099.patch.c8e1167333e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154099#discussion_r781760663
X-GitHub-Login: jonringer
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

Please add yourself as a maintainer when adding a new package.

https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages
