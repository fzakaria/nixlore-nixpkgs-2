From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csharp: 1.23.16 -> 1.25.0
Date: Fri, 29 Jul 2022 16:50:51 +0000
Message-ID: <183385.rc933454177@nixpkgs.nixlore.dev>
In-Reply-To: <183385.rc933332796@nixpkgs.nixlore.dev>
References: <183385@nixpkgs.nixlore.dev> <183385.rc933332796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183385#discussion_r933454177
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

@SuperSandro2000 I've updated the PR with the approach I mentioned above, could you check it?
