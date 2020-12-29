From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transition from paperspace to gradient
Date: Tue, 29 Dec 2020 15:59:57 +0000
Message-ID: <103841.rc549757411@nixpkgs.nixlore.dev>
In-Reply-To: <103841.patch.fa69633f478c@nixpkgs.nixlore.dev>
References: <103841@nixpkgs.nixlore.dev> <103841.patch.fa69633f478c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103841#discussion_r549757411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/log-symbols/default.nix b/pkgs/development/python-modules/log-symbols/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "zwu8b+Go5T8NF0pxa8YlxPhwQ8wh61XdinQM/iJoBVY=";
> +  };
> +
> +  propagatedBuildInputs = [ colorama ];
> +
> +  # tries to use /homeless-shelter to mimic container usage, etc
> +  doCheck = false;
> +

```suggestion
```
