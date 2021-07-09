From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] md-tangle: init at 1.9.1
Date: Fri, 09 Jul 2021 22:50:42 +0000
Message-ID: <129785.rc667244898@nixpkgs.nixlore.dev>
In-Reply-To: <129785.patch.68ab64ca7769@nixpkgs.nixlore.dev>
References: <129785@nixpkgs.nixlore.dev> <129785.patch.68ab64ca7769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129785#discussion_r667244898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/md-tangle/default.nix b/pkgs/development/tools/md-tangle/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    setuptools
> +  ];
> +
> +  meta = with lib; {
> +    description = "Generates (\"tangles\") source code from Markdown documents";
> +    homepage = "https://github.com/joakimmj/md-tangle";
> +    license = licenses.mit;
> +    # maintainers = with maintainers; [ michaelhthomas ];

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add NAME`` into this PR.
