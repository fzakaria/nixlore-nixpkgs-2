From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.openllm: init at 0.2.22
Date: Tue, 15 Aug 2023 02:39:07 +0000
Message-ID: <249128.rc1294131919@nixpkgs.nixlore.dev>
In-Reply-To: <249128.rc1293483838@nixpkgs.nixlore.dev>
References: <249128@nixpkgs.nixlore.dev> <249128.rc1293483838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249128#discussion_r1294131919
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openllm/default.nix b/pkgs/development/python-modules/openllm/default.nix
> @@ -0,0 +1,194 @@
> [...]
> +      tensorflow
> +    ];
> +    ggml = [
> +      # ctransformers
> +    ];
> +    gptq = [
> +      # auto-gptq
> +      # triton

I can confirm, it's `openai-triton`
