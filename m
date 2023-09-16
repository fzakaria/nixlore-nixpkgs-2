From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dooit: 1.0.1 -> 2.0.1
Date: Sat, 16 Sep 2023 20:36:27 +0000
Message-ID: <255047.rc1328006771@nixpkgs.nixlore.dev>
In-Reply-To: <255047.rc1328006509@nixpkgs.nixlore.dev>
References: <255047@nixpkgs.nixlore.dev> <255047.rc1328006509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255047#discussion_r1328006771
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dooit/default.nix b/pkgs/tools/misc/dooit/default.nix
> @@ -5,34 +5,27 @@
> [...]
>      pyyaml
> -    dateparser
> +    textual
>      tzlocal
> -    appdirs
>    ];
>  
>    # No tests available

Please add a https://nixos.org/manual/nixpkgs/stable/#tester-testVersion
