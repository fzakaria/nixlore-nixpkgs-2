From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.foxundermoon.shell-format: init at 7.1.0
Date: Wed, 14 Apr 2021 19:21:07 +0000
Message-ID: <119451.rc613525958@nixpkgs.nixlore.dev>
In-Reply-To: <119451.patch.165db62d93ab@nixpkgs.nixlore.dev>
References: <119451@nixpkgs.nixlore.dev> <119451.patch.165db62d93ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119451#discussion_r613525958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -390,6 +390,21 @@ let
> [...]
> +          maintainers = with maintainers; [ dbirks ];
> +        };
> +        mktplcRef = {
> +          name = "shell-format";
> +          publisher = "foxundermoon";
> +          version = "7.1.0";
> +          sha256 = "09z72mdr5bfdcb67xyzlv7lb9vyjlc3k9ackj4jgixfk40c68cnj";
> +        };

```suggestion
        mktplcRef = {
          name = "shell-format";
          publisher = "foxundermoon";
          version = "7.1.0";
          sha256 = "09z72mdr5bfdcb67xyzlv7lb9vyjlc3k9ackj4jgixfk40c68cnj";
        };
        meta = with lib; {
          downloadPage = "https://marketplace.visualstudio.com/items?itemName=foxundermoon.shell-format";
          homepage = "https://github.com/foxundermoon/vs-shell-format";
          license = licenses.mit;
          maintainers = with maintainers; [ dbirks ];
        };
```
