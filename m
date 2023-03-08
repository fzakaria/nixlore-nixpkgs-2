From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] funlisp: init at 1.2.0
Date: Wed, 08 Mar 2023 14:31:58 +0000
Message-ID: <219773.rc1129530824@nixpkgs.nixlore.dev>
In-Reply-To: <219773.patch.0bd6b820bccb@nixpkgs.nixlore.dev>
References: <219773@nixpkgs.nixlore.dev> <219773.patch.0bd6b820bccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219773#discussion_r1129530824
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/funlisp/default.nix b/pkgs/development/interpreters/funlisp/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  checkPhase = ''
> +    # Simple smoke test
> +    test $(bin/funlisp <(echo "(print (* 2 21))")) -eq 42
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple, embeddable lisp interpreter";
> +    homepage = "https://github.com/brenns10/funlisp";

There is a homepage:

```suggestion
    homepage = "https://funlisp.readthedocs.io";
```
