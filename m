From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csharp: 1.23.16 -> 1.25.0
Date: Fri, 29 Jul 2022 14:47:33 +0000
Message-ID: <183385.rc933349266@nixpkgs.nixlore.dev>
In-Reply-To: <183385.rc933332946@nixpkgs.nixlore.dev>
References: <183385@nixpkgs.nixlore.dev> <183385.rc933332946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183385#discussion_r933349266
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools-csharp/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools-csharp/default.nix
> @@ -1,65 +1,74 @@
> [...]
> +        ".debugger/x86_64/vsdbg-ui"
> +        ".debugger/x86_64/vsdbg"
> +        ".omnisharp/1.39.0-net6.0/OmniSharp"
> +        ".razor/createdump"
> +        ".razor/rzls"
> +      ];
> +    };
> +  }.${stdenv.targetPlatform.system};

I'm unsure on how to do this. Would I do something like `or error "Error message"`?
