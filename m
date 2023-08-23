From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [pre-RFC] maintainer-list: add raitobezarius supportedArchitecture
Date: Wed, 23 Aug 2023 22:24:41 +0000
Message-ID: <251008.rc1303598654@nixpkgs.nixlore.dev>
In-Reply-To: <251008.rc1303385109@nixpkgs.nixlore.dev>
References: <251008@nixpkgs.nixlore.dev> <251008.rc1303385109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251008#discussion_r1303598654
X-GitHub-Login: figsoda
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

I like primary/supported and primary/available, though I wouldn't repeat the primary ones in supported/available.
