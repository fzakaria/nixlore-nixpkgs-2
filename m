From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csharp: 1.23.16 -> 1.25.0
Date: Fri, 29 Jul 2022 16:46:27 +0000
Message-ID: <183385.rc933450968@nixpkgs.nixlore.dev>
In-Reply-To: <183385.rc933332796@nixpkgs.nixlore.dev>
References: <183385@nixpkgs.nixlore.dev> <183385.rc933332796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183385#discussion_r933450968
X-GitHub-Login: GGG-KILLER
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

I mean, if we go that route, one could argue that every binary in this list could be in a variable then we combine them in the arrays
