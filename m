From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: generate vscode extensions
Date: Sun, 03 Jul 2022 18:14:37 +0000
Message-ID: <160978.rc912520089@nixpkgs.nixlore.dev>
In-Reply-To: <160978.patch.adf075290487@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev> <160978.patch.adf075290487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978#discussion_r912520089
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/overrides.nix b/pkgs/applications/editors/vscode/extensions/overrides.nix
> @@ -0,0 +1,301 @@
> [...]
> +    };
> +  };
> +  viktorqvarfordt.vscode-pitch-black-theme.meta.license = licenses.mit;
> +  ms-vsliveshare.vsliveshare = callPackage ./ms-vsliveshare-vsliveshare { };
> +  vspacecode.vspacecode.meta.license = licenses.mit;
> +  vspacecode.whichkey.meta.license = lib.licenses.mit;
> +  xyz.local-history.meta.license = lib.licenses.mit;
> +  llvm-org.lldb-vscode = llvmPackages_8.lldb;

In general I have no clue how this package makes sense as a vscode extension, but it doesn't break anything so I kept it
