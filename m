From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.QURI.vscode-squiggle: init at 0.5.0
Date: Fri, 10 Mar 2023 12:32:32 +0000
Message-ID: <196277.rc1132312253@nixpkgs.nixlore.dev>
In-Reply-To: <196277.patch.e0ee1a63612b@nixpkgs.nixlore.dev>
References: <196277@nixpkgs.nixlore.dev> <196277.patch.e0ee1a63612b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196277#discussion_r1132312253
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/squiggle/default.nix b/pkgs/applications/editors/vscode/extensions/squiggle/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "A simple programming language for intuitive probabilistic estimation";
> +    downloadPage = "https://marketplace.visualstudio.com/items?itemName=QURI.vscode-squiggle";
> +    homepage = "https://squiggle-language.com";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];

```suggestion
    platforms = platforms.unix;
```
Why not `platforms.unix`?
