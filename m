From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsq: replace package test with upstream test script
Date: Thu, 28 Apr 2022 12:55:26 +0000
Message-ID: <170591.rc860854869@nixpkgs.nixlore.dev>
In-Reply-To: <170591.patch.e659d57c6607@nixpkgs.nixlore.dev>
References: <170591@nixpkgs.nixlore.dev> <170591.patch.e659d57c6607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170591#discussion_r860854869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dsq/default.nix b/pkgs/tools/misc/dsq/default.nix
> @@ -22,39 +25,41 @@ buildGoModule rec {
> [...]
> -    };
> +    tests.version = testers.testVersion { package = dsq; };
>    };
> 
>    meta = with lib; {
> -    description = "Commandline tool for running SQL queries against JSON, CSV, Excel, Parquet, and more";
> +    description =
> +      "Commandline tool for running SQL queries against JSON, CSV, Excel, Parquet, and more";

```suggestion
    description = "Commandline tool for running SQL queries against JSON, CSV, Excel, Parquet, and more";
```
