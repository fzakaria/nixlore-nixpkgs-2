From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-extensions.contextmapper.context-mapper-?= =?utf-8?q?vscode-extension:_init=E2=80=A6?=
Date: Mon, 17 Apr 2023 12:20:25 +0000
Message-ID: <200386.rc1168599767@nixpkgs.nixlore.dev>
In-Reply-To: <200386.rc1167894290@nixpkgs.nixlore.dev>
References: <200386@nixpkgs.nixlore.dev> <200386.rc1167894290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200386#discussion_r1168599767
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/contextmapper.context-mapper-vscode-extension/default.nix b/pkgs/applications/editors/vscode/extensions/contextmapper.context-mapper-vscode-extension/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    name = "context-mapper-vscode-extension";
> +    publisher = "contextmapper";
> +    version = "6.7.0";
> +    sha256 = "sha256-vlDVqn1Je0eo5Nf2gyotSvhIa07tWCINe79RZSyMzcA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    graphviz

Thx for the input, I moved it to `buildInputs`
