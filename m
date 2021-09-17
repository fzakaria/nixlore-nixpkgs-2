From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: bundled ripgrep fixed
Date: Fri, 17 Sep 2021 23:38:19 +0000
Message-ID: <138158.rc711401240@nixpkgs.nixlore.dev>
In-Reply-To: <138158.rc710366713@nixpkgs.nixlore.dev>
References: <138158@nixpkgs.nixlore.dev> <138158.rc710366713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138158#discussion_r711401240
X-GitHub-Login: pshirshov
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

I'm not sure if the embedded one is not patched. Anyway it's already there.
