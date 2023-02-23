From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aishell: add new package
Date: Thu, 23 Feb 2023 16:13:17 +0000
Message-ID: <217609.rc1115927835@nixpkgs.nixlore.dev>
In-Reply-To: <217609.patch.e6310d3aea41@nixpkgs.nixlore.dev>
References: <217609@nixpkgs.nixlore.dev> <217609.patch.e6310d3aea41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217609#discussion_r1115927835
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aishell/default.nix b/pkgs/tools/misc/aishell/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    pytest-cov
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A simple Python code that connects to OpenAI's ChatGPT and executes the returned results";
> +    license = lib.licenses.mit;

```suggestion
    license = licenses.mit;
```
