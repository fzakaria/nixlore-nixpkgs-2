From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.zhwu95.riscv: init at 0.0.8
Date: Tue, 31 Jan 2023 20:52:24 +0000
Message-ID: <213607.rc1092468723@nixpkgs.nixlore.dev>
In-Reply-To: <213607.patch.121184ae3bda@nixpkgs.nixlore.dev>
References: <213607@nixpkgs.nixlore.dev> <213607.patch.121184ae3bda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213607#discussion_r1092468723
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3089,6 +3089,22 @@ let
> [...]
> +          sha256 = "sha256-PXaHSEXoN0ZboHIoDg37tZ+Gv6xFXP4wGBS3YS/53TY=";
> +        };
> +        meta = with lib; {
> +          description = "Basic RISC-V colorization and snippets support.";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=zhwu95.riscv";
> +          homepage = "https://github.com/zhuanhao-wu/vscode-riscv-support";
> +          license = licenses.mit;
> +          maintainers = with maintainers; [ CardboardTurkey ];

```suggestion
          maintainers = [ maintainers.CardboardTurkey ];
```
