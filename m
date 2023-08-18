From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.langsmith: 0.0.14 -> 0.0.24
Date: Fri, 18 Aug 2023 15:59:15 +0000
Message-ID: <249977.rc1298615915@nixpkgs.nixlore.dev>
In-Reply-To: <249977.patch.d7c1a98e4b65@nixpkgs.nixlore.dev>
References: <249977@nixpkgs.nixlore.dev> <249977.patch.d7c1a98e4b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249977#discussion_r1298615915
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
> @@ -3,23 +3,24 @@
> [...]
> +  version = "0.0.24";
>    format = "pyproject";
>  
> +  disabled = pythonOlder "3.8";
> +
>    src = fetchFromGitHub {
>      owner = "langchain-ai";
>      repo = "langchainplus-sdk";

```suggestion
    repo = "langsmith-sdk";
```
