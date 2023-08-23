From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [pre-RFC] maintainer-list: add raitobezarius supportedArchitecture
Date: Wed, 23 Aug 2023 21:07:16 +0000
Message-ID: <251008.rc1303542987@nixpkgs.nixlore.dev>
In-Reply-To: <251008.rc1303385109@nixpkgs.nixlore.dev>
References: <251008@nixpkgs.nixlore.dev> <251008.rc1303385109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251008#discussion_r1303542987
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14099,6 +14099,8 @@
>      github = "RaitoBezarius";
>      githubId = 314564;
>      name = "Ryan Lahfa";
> +    supportedArchitectures = [ "x86_64-linux" "riscv64-linux" ];
> +    limitedSupportedArchitectures = [ "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

Maybe even primary/available. I do use _a bit_ of Nix-managed stuff on `aarch64-linux` daily… but really not enough to have primary-platform competence there.
