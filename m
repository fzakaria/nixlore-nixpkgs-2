From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 02:44:55 +0000
Message-ID: <221109.rc1138023711@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1135332906@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1135332906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1138023711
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

No, `development` isn't really a fit. There isn't a section like "inner workings" or so. The entire development section is geared towards getting people started to write modules. It's all "how-to", no reference documentation about the code itself.
