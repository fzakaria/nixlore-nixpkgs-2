From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.valentjn.vscode-ltex: init at 13.0.0
Date: Wed, 10 Nov 2021 00:19:58 +0000
Message-ID: <145001.rc746150042@nixpkgs.nixlore.dev>
In-Reply-To: <145001.patch.784181aca906@nixpkgs.nixlore.dev>
References: <145001@nixpkgs.nixlore.dev> <145001.patch.784181aca906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145001#discussion_r746150042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -1597,6 +1598,34 @@ let
> [...]
> +        mktplcRef = {
> +          name = "vscode-ltex";
> +          publisher = "valentjn";
> +          version = "13.0.0";
> +        };
> +
> +        buildInputs = [ jdk ];
> +

```suggestion
```
