From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kb: init at 0.1.7
Date: Wed, 01 Mar 2023 23:58:20 +0000
Message-ID: <218509.rc1122444263@nixpkgs.nixlore.dev>
In-Reply-To: <218509.rc1118187361@nixpkgs.nixlore.dev>
References: <218509@nixpkgs.nixlore.dev> <218509.rc1118187361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218509#discussion_r1122444263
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

I believe this is part of pytest-cov, but there is no reason for us to do coverage reporting
