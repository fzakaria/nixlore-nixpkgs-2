From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lexicon: 3.9.4 -> 3.11.2
Date: Thu, 02 Jun 2022 14:43:34 +0000
Message-ID: <175939.rc888035985@nixpkgs.nixlore.dev>
In-Reply-To: <175939.patch.c1b234f9c1d5@nixpkgs.nixlore.dev>
References: <175939@nixpkgs.nixlore.dev> <175939.patch.c1b234f9c1d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175939#discussion_r888035985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lexicon/poetry.lock b/pkgs/tools/admin/lexicon/poetry.lock
> @@ -0,0 +1,1741 @@
> [...]
> +tomli = {version = "*", optional = true, markers = "extra == \"toml\""}
> +
> +[package.extras]
> +toml = ["tomli"]
> +
> +[[package]]
> +name = "cryptography"
> +version = "3.4.7"

That version is horrible out of date.
