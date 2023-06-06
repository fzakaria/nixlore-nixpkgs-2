From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.argilla: init at 1.8.0
Date: Tue, 06 Jun 2023 11:20:01 +0000
Message-ID: <235951.rc1219448997@nixpkgs.nixlore.dev>
In-Reply-To: <235951@nixpkgs.nixlore.dev>
References: <235951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235951#discussion_r1219448997
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unstructured/default.nix b/pkgs/development/python-modules/unstructured/default.nix
> @@ -0,0 +1,164 @@
> [...]
> +    tabulate
> +    tqdm
> +    typer
> +    typing-extensions
> +    wrapt
> +    xlsxwriter
> +    zipp
> +  ];

https://github.com/Unstructured-IO/unstructured/blob/main/requirements/base.in

Only these are propagated. The others are extras, that need to be reflected in `passthru.optional-dependencies`.

https://github.com/Unstructured-IO/unstructured/blob/main/setup.py#L72-L84
