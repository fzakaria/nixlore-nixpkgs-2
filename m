From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cshatag: 2019-12-03 -> 2.0
Date: Fri, 27 May 2022 15:55:55 +0000
Message-ID: <174927.rc883743903@nixpkgs.nixlore.dev>
In-Reply-To: <174927.patch.9cced935b96d@nixpkgs.nixlore.dev>
References: <174927@nixpkgs.nixlore.dev> <174927.patch.9cced935b96d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174927#discussion_r883743903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cshatag/default.nix b/pkgs/os-specific/linux/cshatag/default.nix
> @@ -1,25 +1,23 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-jSRMNLS+JnA3coZf9zkOL/buxZubhbftXnxDJx0nwuU=";
>    };
>  
> -  makeFlags = [ "PREFIX=$(out)" "GITVERSION=${version}" ];
> +  vendorSha256 = "sha256-BX7jbYhs3+yeOUvPvz08aV2p14bXNGTag4QYkCHr5DQ=";
> +
> +  ldflags = [ "-s" "-w"];

```suggestion
  ldflags = [ "-s" "-w" ];
```
