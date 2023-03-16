From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 02:36:29 +0000
Message-ID: <221109.rc1138019713@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1135332906@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1135332906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1138019713
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config-standard.nix b/nixos/lib/eval-config-standard.nix
> @@ -0,0 +1,68 @@
> [...]
> +                      `config._module.args` should be preferred when possible.
> +
> +    Return:
> +
> +      An attribute set containing `config.system.build.toplevel` among other
> +      attributes. See `lib.evalModules` in the Nixpkgs library.
> +
> +   */

@fricklerhandwerk `./nixos/doc/manual/development` would be ok here?
