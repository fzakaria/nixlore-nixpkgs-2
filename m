From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: don't fixup on darwin
Date: Sat, 22 Oct 2022 23:42:18 +0000
Message-ID: <197249.rc1002600454@nixpkgs.nixlore.dev>
In-Reply-To: <197249.patch.b29b81e45855@nixpkgs.nixlore.dev>
References: <197249@nixpkgs.nixlore.dev> <197249.patch.b29b81e45855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197249#discussion_r1002600454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -46,6 +46,8 @@ in
>  
>      updateScript = ./update-vscode.sh;
>  
> +    dontFixup = stdenv.isDarwin;

A short comment why we want this wouldn't hurt
