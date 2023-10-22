From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2023-09-15 (python3: 3.10 -> 3.11)
Date: Sun, 22 Oct 2023 06:56:18 +0000
Message-ID: <251878.rc1367849285@nixpkgs.nixlore.dev>
In-Reply-To: <251878.rc1367828186@nixpkgs.nixlore.dev>
References: <251878@nixpkgs.nixlore.dev> <251878.rc1367828186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251878#discussion_r1367849285
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickhouse-cli/default.nix b/pkgs/development/python-modules/clickhouse-cli/default.nix
> @@ -10,11 +10,12 @@
>  
>  buildPythonPackage rec {
>    pname = "clickhouse-cli";
> -  version = "0.3.8";
> +  version = "0.3.9";
> +  format = "pyproject";

Thanks for your report.
Unfortunately, we cannot check that all packages are working correctly.
Would you please either fix the packages or if necessary, revert and submit a PR? Feel free to ping me on that.
Also, I would appreciate it if you would consider adding a test, which will help us notice the breakage more quickly.
