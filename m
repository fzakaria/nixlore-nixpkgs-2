From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kb: init at 0.1.7
Date: Mon, 27 Feb 2023 00:49:13 +0000
Message-ID: <218509.rc1118187667@nixpkgs.nixlore.dev>
In-Reply-To: <218509.rc1118187361@nixpkgs.nixlore.dev>
References: <218509@nixpkgs.nixlore.dev> <218509.rc1118187361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218509#discussion_r1118187667
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kb/default.nix b/pkgs/tools/misc/kb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    colored
> +    toml
> +    attrs
> +    gitpython
> +  ];
> +
> +  nativeCheckInputs = [ python3Packages.pytest ];

We might need to patch out the `--cov` flags for this to work
