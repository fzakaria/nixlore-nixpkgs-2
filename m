From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pydrive: drop
Date: Wed, 01 Jun 2022 16:00:32 +0000
Message-ID: <175755.rc886978897@nixpkgs.nixlore.dev>
In-Reply-To: <175755.patch.1bd06ce4c68d@nixpkgs.nixlore.dev>
References: <175755@nixpkgs.nixlore.dev> <175755.patch.1bd06ce4c68d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175755#discussion_r886978897
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -108,6 +108,7 @@ mapAliases ({
>    prometheus_client = prometheus-client; # added 2021-06-10
>    prompt_toolkit = prompt-toolkit; # added 2021-07-22
>    pur = throw "pur has been renamed to pkgs.pur"; # added 2021-11-08
> +  pydrive = throw "pydrive is broken and deprecated and has been replaced with pydrive."; # added 2022-06-01

```suggestion
  pydrive = throw "pydrive is broken and deprecated and has been replaced with pydrive2."; # added 2022-06-01
```
?
