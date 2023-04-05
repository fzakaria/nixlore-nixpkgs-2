From: "G3zz" <G3zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/darwin-builder: add disk space options
Date: Wed, 05 Apr 2023 09:50:48 +0000
Message-ID: <224480.rc1158290241@nixpkgs.nixlore.dev>
In-Reply-To: <224480.rc1157415197@nixpkgs.nixlore.dev>
References: <224480@nixpkgs.nixlore.dev> <224480.rc1157415197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224480#discussion_r1158290241
X-GitHub-Login: G3zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -61,3 +61,74 @@ builders-use-substitutes = true
> [...]
> +
> +## Reconfiguring the builder
> +
> +Initially you should not change the builder configuration else you will not be
> +able to use the binary cache. However, after you have the builder running locally
> +you may use it to build a modified builder with additional storage or memory.
> +To do this, import the `macos-builder` module into your nix configuration and
> +edit the `virtualisation.darwin-builder.*` parameters as desired and rebuild.

Yes, that's correct - I'll add an additional sentence or two to explain
