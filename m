From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: 0.10.3 -> unstable-2021-08-13
Date: Wed, 25 Aug 2021 11:34:37 +0000
Message-ID: <135659.rc695664653@nixpkgs.nixlore.dev>
In-Reply-To: <135659.patch.3194cede123e@nixpkgs.nixlore.dev>
References: <135659@nixpkgs.nixlore.dev> <135659.patch.3194cede123e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135659#discussion_r695664653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -49,19 +49,20 @@ let
> [...]
> +  version = "unstable-2021-08-13";
>  
>    src = fetchFromGitHub {
>      owner = "huggingface";
>      repo = pname;
> -    rev = "python-v${version}";
> -    hash = "sha256-X7aUiJJjB2ZDlE8LbK7Pn/15SLTZbP8kb4l9ED7/xvU=";
> +    #rev = "python-v${version}";

```suggestion
```
