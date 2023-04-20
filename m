From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-ls: init at 0.0.3
Date: Thu, 20 Apr 2023 08:34:25 +0000
Message-ID: <227150.rc1172263273@nixpkgs.nixlore.dev>
In-Reply-To: <227150.r1393491263@nixpkgs.nixlore.dev>
References: <227150@nixpkgs.nixlore.dev> <227150.r1393491263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227150#discussion_r1172263273
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/helm-ls/default.nix b/pkgs/development/tools/misc/helm-ls/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Language server for Helm";
> +    changelog = "https://github.com/mrjosh/helm-ls/releases/tag/v${version}";
> +    homepage = "https://github.com/mrjosh/helm-ls";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ stehessel ];

```suggestion
    maintainers = with maintainers; [ stehessel ];
    mainProgram = "helm_ls";
```
