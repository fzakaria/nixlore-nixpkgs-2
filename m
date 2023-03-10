From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.QURI.vscode-squiggle: init at 0.5.0
Date: Fri, 10 Mar 2023 12:38:39 +0000
Message-ID: <196277.rc1132319050@nixpkgs.nixlore.dev>
In-Reply-To: <196277.patch.e0ee1a63612b@nixpkgs.nixlore.dev>
References: <196277@nixpkgs.nixlore.dev> <196277.patch.e0ee1a63612b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196277#discussion_r1132319050
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2047,6 +2047,8 @@ let
>          };
>        };
>  
> +      QURI.vscode-squiggle = callPackage ./squiggle { };

```suggestion
      QURI.vscode-squiggle = callPackage ./QURI.vscode-squiggle { };
```
Upstream uses name as: `QURI.vscode-squiggle`
Ideally, we should follow up with that.
