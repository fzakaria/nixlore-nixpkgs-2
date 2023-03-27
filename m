From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vscode-extensions: clean up
Date: Mon, 27 Mar 2023 19:47:23 +0000
Message-ID: <223434.rc1149721708@nixpkgs.nixlore.dev>
In-Reply-To: <223434.patch.11df65743da9@nixpkgs.nixlore.dev>
References: <223434@nixpkgs.nixlore.dev> <223434.patch.11df65743da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223434#discussion_r1149721708
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2010,55 +2058,7 @@ let
> [...]
> -          version = "0.1.5";
> -          sha256 = "1p6r5vkzvwvxif3wxqi9599vplabzig27fzzz0bx9z0awfglzyi7";
> -        };
> -        meta = {
> -          license = lib.licenses.mit;
> -        };
> -      };
> +      ms-vscode-remote.remote-ssh = callPackage ./ms-vscode-remote.remote-ssh { };

`ms-vscode` comes before `ms-vscode-remote` when sorting alphabetically because it is shorter.
