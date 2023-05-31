From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount-mode: init at 2023-02-04
Date: Wed, 31 May 2023 23:40:03 +0000
Message-ID: <228942.rc1212418748@nixpkgs.nixlore.dev>
In-Reply-To: <228942.patch.e66ff4e6a836@nixpkgs.nixlore.dev>
References: <228942@nixpkgs.nixlore.dev> <228942.patch.e66ff4e6a836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228942#discussion_r1212418748
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/beancount/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/beancount/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, melpaBuild
> +, fetchFromGitHub
> +, emacs
> +, writeText
> +,
> +}:
> +let
> +  rev = "519bfd868f206ed2fc538a57cdb631c4fec3c93e";

I don't see why you put `rev` in the let block but nothing else.
