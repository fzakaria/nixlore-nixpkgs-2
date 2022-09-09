From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Fri, 09 Sep 2022 20:26:54 +0000
Message-ID: <189318.rc967439389@nixpkgs.nixlore.dev>
In-Reply-To: <189318.rc967438142@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.rc967438142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r967439389
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -255,6 +255,23 @@ in
> [...]
> +          DocBook documentation will cause a manual build error; additionally a new
> +          renderer may be used.
> +
> +          ::: {.note}
> +          The `false` setting for this option is not yet fully supported. While it
> +          should work fine and produce the same output as the previous toolchain
> +          using DocBook it may not work in all circumstances. It is always permissible
> +          to set this to `true` when it was set to `false` previously.

that documentation is expected to not break if this has been set to `false` at some point and only markdown documentation added after that. setting it to false *may* break stuff, but unsetting it *should* definitely fix those breakages
