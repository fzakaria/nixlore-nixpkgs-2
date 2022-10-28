From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.idris2-mode: init at 1.1
Date: Fri, 28 Oct 2022 00:03:34 +0000
Message-ID: <198162.rc1007471602@nixpkgs.nixlore.dev>
In-Reply-To: <198162.patch.db7ebddc7f9b@nixpkgs.nixlore.dev>
References: <198162@nixpkgs.nixlore.dev> <198162.patch.db7ebddc7f9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198162#discussion_r1007471602
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/idris2-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/idris2-mode/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-rTeVjkAw44Q35vjaERs4uoZRJ6XR3FKplEUCVPHhY7Q=";
> +  };
> +
> +  buildInputs = [
> +    emacs
> +  ] ++ propagatedUserEnvPkgs;

I don't think this is needed.

```suggestion
```
