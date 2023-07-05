From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Wed, 05 Jul 2023 09:02:36 +0000
Message-ID: <241528.rc1252790589@nixpkgs.nixlore.dev>
In-Reply-To: <241528.rc1252558371@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.rc1252558371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1252790589
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,88 @@
> [...]
> +    programs = {
> +      zsh.interactiveShellInit = ''
> +        eval "$(direnv hook zsh)"
> +      '';
> +      bash.interactiveShellInit = ''
> +        eval "$(direnv hook bash)"
> +      '';
> +      fish.interactiveShellInit = ''

It's the type `strings concatenated with "\n"` so it'll be merged
