From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z & nixos/programs.z: init at 1622481819
Date: Sun, 31 Oct 2021 21:13:03 +0000
Message-ID: <143756.rc739876902@nixpkgs.nixlore.dev>
In-Reply-To: <143756.patch.0f8c463466e2@nixpkgs.nixlore.dev>
References: <143756@nixpkgs.nixlore.dev> <143756.patch.0f8c463466e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143756#discussion_r739876902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/z.nix b/nixos/modules/programs/z.nix
> @@ -0,0 +1,109 @@
> [...]
> +          Automatically have z handle the PROMPT_COMMAND/precmd.
> +
> +          Note: if you override your PROMPT_COMMAND after z does, it will override the changes z makes, and z will not work. You can do something like
> +
> +          export PROMPT_COMMAND="my-prompt-command $PROMPT_COMMAND"
> +
> +          to fix this.
> +          '';

```suggestion
        prompt-command = ''
          Automatically have z handle the PROMPT_COMMAND/precmd.
          Note: if you override your PROMPT_COMMAND after z does, it will override the changes z makes, and z will not work. You can do something like
          export PROMPT_COMMAND="my-prompt-command $PROMPT_COMMAND"
          to fix this.
        '';
```
