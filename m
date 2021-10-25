From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Mon, 25 Oct 2021 15:18:17 +0000
Message-ID: <142850.rc735707407@nixpkgs.nixlore.dev>
In-Reply-To: <142850.rc735602620@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.rc735602620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r735707407
X-GitHub-Login: kubukoz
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

I'm using it twice, thought I'd have a separate binding for the extracted value. Adding a throw though.
