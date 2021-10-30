From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z & nixos/programs.z: init at 1622481819
Date: Sat, 30 Oct 2021 23:54:50 +0000
Message-ID: <143756.rc739734498@nixpkgs.nixlore.dev>
In-Reply-To: <143756.rc739731909@nixpkgs.nixlore.dev>
References: <143756@nixpkgs.nixlore.dev> <143756.rc739731909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143756#discussion_r739734498
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/z.nix b/nixos/modules/programs/z.nix
> @@ -0,0 +1,109 @@
> [...]
> +      }
> +      // make-bool-options bool-options
> +      // make-str-options str-options;
> +
> +    config =
> +      let cfg = config.programs.z; in
> +      { environment =
> +          { interactiveShellInit =

> What shells does this support?

I think it tries to be as portable as possible, so maybe all POSIX shells? Looking through the codebase, I see only bash and zsh mentioned explicitly.
