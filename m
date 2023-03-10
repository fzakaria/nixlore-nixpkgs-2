From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.QURI.vscode-squiggle: init at 0.5.0
Date: Fri, 10 Mar 2023 12:33:56 +0000
Message-ID: <196277.rc1132313883@nixpkgs.nixlore.dev>
In-Reply-To: <196277.patch.e0ee1a63612b@nixpkgs.nixlore.dev>
References: <196277@nixpkgs.nixlore.dev> <196277.patch.e0ee1a63612b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196277#discussion_r1132313883
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/squiggle/default.nix b/pkgs/applications/editors/vscode/extensions/squiggle/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    name = "vscode-squiggle";
> +    publisher = "QURI";
> +    inherit version;
> +    sha256 = "sha256-xkl6K2F3lc8bCds4pz/tHRiuAyk8l5HRfp9nxkUj/AI=";
> +  };
> +
> +  meta = with lib; {
> +    description = "A simple programming language for intuitive probabilistic estimation";

```suggestion
    description = "A VSCode extension for Squiggle language support";
```
