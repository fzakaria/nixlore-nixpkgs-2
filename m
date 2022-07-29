From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csharp: 1.23.16 -> 1.25.0
Date: Fri, 29 Jul 2022 14:30:24 +0000
Message-ID: <183385.rc933332946@nixpkgs.nixlore.dev>
In-Reply-To: <183385.patch.96b6d213cc26@nixpkgs.nixlore.dev>
References: <183385@nixpkgs.nixlore.dev> <183385.patch.96b6d213cc26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183385#discussion_r933332946
X-GitHub-Login: SuperSandro2000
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

missing or throw unsupported platform
