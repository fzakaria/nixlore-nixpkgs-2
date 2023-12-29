From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.csv2md: init at 1.1.1
Date: Fri, 29 Dec 2023 09:38:32 +0000
Message-ID: <236913.rc1438117169@nixpkgs.nixlore.dev>
In-Reply-To: <236913.patch.a6b892a57537@nixpkgs.nixlore.dev>
References: <236913@nixpkgs.nixlore.dev> <236913.patch.a6b892a57537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236913#discussion_r1438117169
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/csv2md/default.nix b/pkgs/development/python-modules/csv2md/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/lzakharov/csv2md";
> +    description = "Command line tool for converting CSV files into Markdown tables.";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.matthewcroughan ];
> +    platforms = lib.platforms.all;

```suggestion
```
We don't need to set platforms for python package since it is already set by default.
