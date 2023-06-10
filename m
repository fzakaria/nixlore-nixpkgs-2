From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount-mode: init at 2023-02-04
Date: Sat, 10 Jun 2023 05:16:18 +0000
Message-ID: <228942.rc1225107897@nixpkgs.nixlore.dev>
In-Reply-To: <228942.rc1212418748@nixpkgs.nixlore.dev>
References: <228942@nixpkgs.nixlore.dev> <228942.rc1212418748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228942#discussion_r1225107897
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

I get that. What I was wondering why `sha256` & others that will be updated in lock-step are not also in the `let` block.
