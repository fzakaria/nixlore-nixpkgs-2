From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/darwin-builder: add disk space options
Date: Tue, 04 Apr 2023 15:18:39 +0000
Message-ID: <224480.rc1157415197@nixpkgs.nixlore.dev>
In-Reply-To: <224480.patch.6015c83f1ec4@nixpkgs.nixlore.dev>
References: <224480@nixpkgs.nixlore.dev> <224480.patch.6015c83f1ec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224480#discussion_r1157415197
X-GitHub-Login: Gabriella439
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

Can you elaborate on this?  It makes it sound like you need to edit `macos-builder.nix` but after your changes I believe you only need to set the right `virtualisation.darwin-builder.*` settings in `flake.nix`
