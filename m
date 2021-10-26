From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Tue, 26 Oct 2021 14:27:00 +0000
Message-ID: <142850.rc736603440@nixpkgs.nixlore.dev>
In-Reply-To: <142850.rc735602620@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.rc735602620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r736603440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      coreutils
> +      autoPatchelfHook
> +      completionsHook
> +    ];
> +  src =
> +    let
> +      asset = assets."${system}";
> +    in

I want it to be like this https://github.com/NixOS/nixpkgs/blob/d5986177b89d2e71d89307897c8a1af002280271/pkgs/development/compilers/fasmg/default.nix#L35

Where you only have one system and throw and assign that output to a variable and use re-use that.
