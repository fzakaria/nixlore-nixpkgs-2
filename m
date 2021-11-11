From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hercules-ci-*, cachix: nix: 2.3 -> 2.4
Date: Thu, 11 Nov 2021 12:38:37 +0000
Message-ID: <145383.rc747464917@nixpkgs.nixlore.dev>
In-Reply-To: <145383.rc747444186@nixpkgs.nixlore.dev>
References: <145383@nixpkgs.nixlore.dev> <145383.rc747444186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145383#discussion_r747464917
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -209,6 +209,13 @@ common =
>      ];
>    });
>  
> +  # master: https://github.com/NixOS/nix/pull/5536
> +  # 2.4: https://github.com/NixOS/nix/pull/5537
> +  installNlohmannJsonPatch = fetchpatch {
> +    url = "https://github.com/NixOS/nix/pull/5536.diff";

True, but this solution was suggested by Eelco in an earlier (chaotic) iteration of the PR, https://github.com/NixOS/nix/pull/4904#issuecomment-858510744
