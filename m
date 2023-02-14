From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gdtoolkit: Use lark_0_8_0 (split from python3Packages.lark) and enable tests
Date: Tue, 14 Feb 2023 19:24:41 +0000
Message-ID: <216329.rc1106275423@nixpkgs.nixlore.dev>
In-Reply-To: <216329.patch.5fcf3665ed06@nixpkgs.nixlore.dev>
References: <216329@nixpkgs.nixlore.dev> <216329.patch.5fcf3665ed06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216329#discussion_r1106275423
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7581,6 +7581,8 @@ with pkgs;
>  
>    gdmap = callPackage ../tools/system/gdmap { };
>  
> +  gdtoolkit = callPackage ../development/tools/gdtoolkit { };

suggestion: add gdtoolkit to `python-aliases.nix` so that people know that it got moved
