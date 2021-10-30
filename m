From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z & nixos/programs.z: init at 1622481819
Date: Sat, 30 Oct 2021 23:19:14 +0000
Message-ID: <143756.rc739731909@nixpkgs.nixlore.dev>
In-Reply-To: <143756.patch.0f8c463466e2@nixpkgs.nixlore.dev>
References: <143756@nixpkgs.nixlore.dev> <143756.patch.0f8c463466e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143756#discussion_r739731909
X-GitHub-Login: legendofmiracles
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

What shells does this support? I know that there's a special fish z program, I think it would be cleaner to add it to each enabled shells' init than generally everywhere

Correct me if this is not applicable here
