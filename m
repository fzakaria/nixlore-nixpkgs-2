From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbcl: cleanup old versions
Date: Tue, 11 Apr 2023 18:31:54 +0000
Message-ID: <209024.rc1163187796@nixpkgs.nixlore.dev>
In-Reply-To: <209024.rc1162065123@nixpkgs.nixlore.dev>
References: <209024@nixpkgs.nixlore.dev> <209024.rc1162065123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209024#discussion_r1163187796
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
> @@ -4,7 +4,9 @@
>  , wrapLisp
>  # Broken on newer versions:
>  # https://gitlab.common-lisp.net/clpm/clpm/-/issues/51
> -, sbcl_2_0_8
> +# Once that bug is fixed, replace this with regular ‘sbcl’ and remove all
> +# references to sbcl 2.1.9 from nixpkgs, including from sbcl/2.x.nix.
> +, _sbcl_2_1_9

Sure, this looks like an improvement to me.
