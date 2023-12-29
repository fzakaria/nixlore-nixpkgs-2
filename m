From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.csv2md: init at 1.1.1
Date: Fri, 29 Dec 2023 09:34:18 +0000
Message-ID: <236913.rc1438115521@nixpkgs.nixlore.dev>
In-Reply-To: <236913.patch.a6b892a57537@nixpkgs.nixlore.dev>
References: <236913@nixpkgs.nixlore.dev> <236913.patch.a6b892a57537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236913#discussion_r1438115521
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/csv2md/default.nix b/pkgs/development/python-modules/csv2md/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "csv2md";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "lzakharov";
> +    repo = pname;

```suggestion
    repo = "csv2md";
```
pname and repo are semantically different, so please avoid reusing pname.
