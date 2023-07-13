From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-lsp: init at 1.2.5
Date: Thu, 13 Jul 2023 15:29:54 +0000
Message-ID: <243285.rc1262730664@nixpkgs.nixlore.dev>
In-Reply-To: <243285.patch.72fa91b9db07@nixpkgs.nixlore.dev>
References: <243285@nixpkgs.nixlore.dev> <243285.patch.72fa91b9db07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243285#discussion_r1262730664
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11113,6 +11113,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Carbon PCSC;
>    };
>  
> +  openscad-lsp = callPackage ../development/tools/language-servers/openscad-lsp { };

all-packages.nix is a mess, but it would be great if we could move this to the language-server section starting around line 18,000.
