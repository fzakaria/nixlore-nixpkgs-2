From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 20:03:01 +0000
Message-ID: <212684.rc1088287798@nixpkgs.nixlore.dev>
In-Reply-To: <212684.patch.e8c5618b67ca@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.patch.e8c5618b67ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088287798
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -148,42 +148,19 @@ in rec {
> [...]
> -            inherit markdown-it-py;
> -            disableTests = true;
> -          };
> -        in [
> -          markdown-it-py
> -          mdit-py-plugins
> -        ]))
> +      pkgs.nixos-render-docs

This is fantastic!
It seems that `nixos/tests/installer.nix` can now be fixed in a somewhat durable manner.
