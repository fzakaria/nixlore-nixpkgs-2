From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_14: init at 1.14.0
Date: Tue, 06 Sep 2022 11:27:25 +0000
Message-ID: <189355.rc963592487@nixpkgs.nixlore.dev>
In-Reply-To: <189355.rc962343398@nixpkgs.nixlore.dev>
References: <189355@nixpkgs.nixlore.dev> <189355.rc962343398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189355#discussion_r963592487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/elixir/1.14.nix b/pkgs/development/interpreters/elixir/1.14.nix
> @@ -0,0 +1,10 @@
> +{ mkDerivation }:
> +
> +# How to obtain `sha256`:
> +# nix-prefetch-url --unpack https://github.com/elixir-lang/elixir/archive/v${version}.tar.gz

> PS: There are probably more of this comments across the code base from me - should I remove them all?

If the download link is not obvious then we can keep it but for github downloads at least we do not require them.
