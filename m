From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-lsp: init at 1.2.5
Date: Thu, 13 Jul 2023 15:32:05 +0000
Message-ID: <243285.rc1262733346@nixpkgs.nixlore.dev>
In-Reply-To: <243285.patch.72fa91b9db07@nixpkgs.nixlore.dev>
References: <243285@nixpkgs.nixlore.dev> <243285.patch.72fa91b9db07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243285#discussion_r1262733346
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/openscad-lsp/default.nix b/pkgs/development/tools/language-servers/openscad-lsp/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A LSP (Language Server Protocol) server for OpenSCAD";
> +    homepage = "https://github.com/Leathong/openscad-LSP";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ c-h-johnson ];
> +    mainProgram = "openscad-lsp";

```suggestion
```
`mainProgram` is not needed here because it is the same value as `pname`.
