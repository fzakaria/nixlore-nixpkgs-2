From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.langsmith: 0.0.14 -> 0.0.24
Date: Fri, 18 Aug 2023 15:59:29 +0000
Message-ID: <249977.rc1298616126@nixpkgs.nixlore.dev>
In-Reply-To: <249977.patch.d7c1a98e4b65@nixpkgs.nixlore.dev>
References: <249977@nixpkgs.nixlore.dev> <249977.patch.d7c1a98e4b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249977#discussion_r1298616126
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
> @@ -39,15 +40,18 @@ buildPythonPackage rec {
> [...]
> -  pythonImportsCheck = [ "langsmith" ];
> +  pythonImportsCheck = [
> +    "langsmith"
> +  ];
>  
>    meta = with lib; {
>      description = "Client library to connect to the LangSmith LLM Tracing and Evaluation Platform";
>      homepage = "https://github.com/langchain-ai/langchainplus-sdk";

```suggestion
    homepage = "https://github.com/langchain-ai/langsmith-sdk";
```
