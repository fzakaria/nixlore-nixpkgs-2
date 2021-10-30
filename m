From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z & nixos/programs.z: init at 1622481819
Date: Sat, 30 Oct 2021 23:55:58 +0000
Message-ID: <143756.rc739734596@nixpkgs.nixlore.dev>
In-Reply-To: <143756.rc739731909@nixpkgs.nixlore.dev>
References: <143756@nixpkgs.nixlore.dev> <143756.rc739731909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143756#discussion_r739734596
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

I can add it to just bash's and zhs's (depending on what's enabled) if you think that would be more appropriate.
