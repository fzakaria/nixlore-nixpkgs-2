From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] centrifugo: init at 5.1.1
Date: Fri, 08 Sep 2023 01:34:58 +0000
Message-ID: <253918.rc1319258729@nixpkgs.nixlore.dev>
In-Reply-To: <253918.rc1319248445@nixpkgs.nixlore.dev>
References: <253918@nixpkgs.nixlore.dev> <253918.rc1319248445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253918#discussion_r1319258729
X-GitHub-Login: tie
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

This makes reading raw Markdown a bit easier since long URLs are not interleaved with text.
