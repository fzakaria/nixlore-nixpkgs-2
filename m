From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgithub: support for sparse checkouts
Date: Sun, 21 Feb 2021 12:59:38 +0000
Message-ID: <113689.rc579803926@nixpkgs.nixlore.dev>
In-Reply-To: <113689.patch.4f709ba2456e@nixpkgs.nixlore.dev>
References: <113689@nixpkgs.nixlore.dev> <113689.patch.4f709ba2456e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113689#discussion_r579803926
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -28,9 +29,9 @@ let
>      '';
>      netrcImpureEnvVars = [ "${varBase}USERNAME" "${varBase}PASSWORD" ];
>    };
> -  fetcherArgs = (if useFetchGit
> +  fetcherArgs = (if useFetchGit || sparseCheckout != null

```suggestion
  fetcherArgs = (if useFetchGit
```
