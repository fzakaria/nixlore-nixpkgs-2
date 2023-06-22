From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-lint-community: init at 0.2.1
Date: Thu, 22 Jun 2023 10:57:47 +0000
Message-ID: <234895.rc1238363322@nixpkgs.nixlore.dev>
In-Reply-To: <234895.patch.0415163b68ff@nixpkgs.nixlore.dev>
References: <234895@nixpkgs.nixlore.dev> <234895.patch.0415163b68ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234895#discussion_r1238363322
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixpkgs-lint/default.nix b/pkgs/tools/nix/nixpkgs-lint/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  cargoHash = "sha256-LWtBO0Ai5cOtnfZElBrHZ7sDdp3ddfcCRdTA/EEDPfE=";
> +
> +  meta = with lib; {
> +    description = "A fast semantic linter for Nix using tree-sitter";
> +    homepage = "https://github.com/nix-community/nixpkgs-lint";
> +    changelog = "https://github.com/nix-community/nixpkgs-lint/releases/tag/${src.rev}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ figsoda ];

```suggestion
    maintainers = with maintainers; [ figsoda artturin ];
```
