From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.chenglou92.rescript-vscode: init at 1.1.3
Date: Thu, 21 Oct 2021 21:19:37 +0000
Message-ID: <140433.rc734054013@nixpkgs.nixlore.dev>
In-Reply-To: <140433.patch.dae098f47299@nixpkgs.nixlore.dev>
References: <140433@nixpkgs.nixlore.dev> <140433.patch.dae098f47299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140433#discussion_r734054013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/rescript/rescript-editor-analysis.nix b/pkgs/misc/vscode-extensions/rescript/rescript-editor-analysis.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.1.3";
> +
> +  src = (fetchFromGitHub {
> +    owner = "rescript-lang";
> +    repo = "rescript-vscode";
> +    rev = "8d0412a72307b220b7f5774e2612760a2d429059";
> +    sha256 = "rHQtfuIiEWlSPuZvNpEafsvlXCj2Uv1YRR1IfvKfC2s=";
> +  });

```suggestion
  src = fetchFromGitHub {
    owner = "rescript-lang";
    repo = "rescript-vscode";
    rev = "8d0412a72307b220b7f5774e2612760a2d429059";
    sha256 = "rHQtfuIiEWlSPuZvNpEafsvlXCj2Uv1YRR1IfvKfC2s=";
  };
```
