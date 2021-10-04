From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.chenglou92.rescript-vscode: init at 1.1.3
Date: Mon, 04 Oct 2021 12:36:32 +0000
Message-ID: <140433.rc721321103@nixpkgs.nixlore.dev>
In-Reply-To: <140433.patch.dae098f47299@nixpkgs.nixlore.dev>
References: <140433@nixpkgs.nixlore.dev> <140433.patch.dae098f47299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140433#discussion_r721321103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/rescript/default.nix b/pkgs/misc/vscode-extensions/rescript/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  mktplcRef = {
> +    name = "rescript-vscode";
> +    publisher = "chenglou92";
> +    version = "1.1.3";
> +    sha256 = "1c1ipxgm0f0a3vlnhr0v85jr5l3rwpjzh9w8nv2jn5vgvpas0b2a";
> +  };
> +  postPatch = ''
> +    rm -rf ${analysisDir}

```suggestion
    rm -r ${analysisDir}
```
