From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Tue, 26 Oct 2021 16:25:13 +0000
Message-ID: <142850.rc736718533@nixpkgs.nixlore.dev>
In-Reply-To: <142850.rc735602620@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.rc735602620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r736718533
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

I had that originally, but I'm reusing the list of systems for `platforms` in meta. I could hardcode it instead, but I think it works nicely if we don't duplicate the list of supported systems. What do you think?
