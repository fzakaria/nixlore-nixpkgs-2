From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.openai: init at 0.11.4
Date: Sat, 11 Dec 2021 00:57:39 +0000
Message-ID: <147185.rc767065028@nixpkgs.nixlore.dev>
In-Reply-To: <147185.rc755537926@nixpkgs.nixlore.dev>
References: <147185@nixpkgs.nixlore.dev> <147185.rc755537926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147185#discussion_r767065028
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pandas
> +    pandas-stubs
> +    requests
> +    tqdm
> +  ];
> +
> +  # Tests aren't included in package
> +  doCheck = false;

Done.
