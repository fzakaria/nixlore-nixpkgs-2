From: "michaelhthomas" <michaelhthomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] md-tangle: init at 1.9.1
Date: Sun, 11 Jul 2021 00:46:23 +0000
Message-ID: <129785.rc667402542@nixpkgs.nixlore.dev>
In-Reply-To: <129785.rc667244898@nixpkgs.nixlore.dev>
References: <129785@nixpkgs.nixlore.dev> <129785.rc667244898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129785#discussion_r667402542
X-GitHub-Login: michaelhthomas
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

Done, thanks for the help!
