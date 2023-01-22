From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Sun, 22 Jan 2023 23:46:14 +0000
Message-ID: <200788.rc1083568433@nixpkgs.nixlore.dev>
In-Reply-To: <200788.rc1082195202@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev> <200788.rc1082195202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#discussion_r1083568433
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  preBuild = ''
> +    make compile-protos
> +  '';
> +
> +  preCheck = ''
> +    # Some tests try to run mkdir $HOME
> +    HOME=$(mktemp -d)

Thats good to know
