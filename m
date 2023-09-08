From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] centrifugo: init at 5.1.1
Date: Fri, 08 Sep 2023 01:12:43 +0000
Message-ID: <253918.rc1319248445@nixpkgs.nixlore.dev>
In-Reply-To: <253918.patch.3be1aab86f69@nixpkgs.nixlore.dev>
References: <253918@nixpkgs.nixlore.dev> <253918.patch.3be1aab86f69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253918#discussion_r1319248445
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/centrifugo.nix b/nixos/modules/services/networking/centrifugo.nix
> @@ -0,0 +1,81 @@
> [...]
> +    package = lib.mkPackageOptionMD pkgs "centrifugo" { };
> +
> +    settings = lib.mkOption {
> +      default = { };
> +      type = format.type;
> +      description = lib.mdDoc ''
> +        Declarative Centrifugo configuration. See the [Centrifugo
> +        documentation] for a list of options.

I have never seen this syntax for a link and it is not listed in the commonmark [website](https://commonmark.org/help/)
