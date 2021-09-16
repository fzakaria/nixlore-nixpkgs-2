From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: bundled ripgrep fixed
Date: Thu, 16 Sep 2021 18:20:06 +0000
Message-ID: <138158.rc710366713@nixpkgs.nixlore.dev>
In-Reply-To: <138158.patch.d25215779e4e@nixpkgs.nixlore.dev>
References: <138158@nixpkgs.nixlore.dev> <138158.patch.d25215779e4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138158#discussion_r710366713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -121,6 +121,9 @@ let
>          --replace "/usr/bin/pkexec" "/run/wrappers/bin/pkexec" \
>          --replace "/bin/bash" "${bash}/bin/bash"
>        rm -rf "$packed"
> +
> +      # this fixes bundled ripgrep
> +      chmod +x resources/app/node_modules/vscode-ripgrep/bin/rg

Why are we not using the nixpkgs one?
