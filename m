From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csharp: 1.23.16 -> 1.25.0
Date: Fri, 29 Jul 2022 14:30:15 +0000
Message-ID: <183385.rc933332796@nixpkgs.nixlore.dev>
In-Reply-To: <183385.patch.96b6d213cc26@nixpkgs.nixlore.dev>
References: <183385@nixpkgs.nixlore.dev> <183385.patch.96b6d213cc26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183385#discussion_r933332796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools-csharp/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools-csharp/default.nix
> @@ -1,65 +1,74 @@
> [...]
> +    };
> +    aarch64-linux = {
> +      url = "https://github.com/OmniSharp/omnisharp-vscode/releases/download/v1.25.0/csharp-1.25.0-linux-arm64.vsix";
> +      sha256 = "0nsjgrb7y4w71w1gnrf50ifwbmjidi4vrw2fyfmch7lgjl8ilnhd";
> +      binaries = [
> +        ".debugger/vsdbg-ui"
> +        ".debugger/vsdbg"
> +        ".omnisharp/1.39.0-net6.0/OmniSharp"

this should also be in one variable
