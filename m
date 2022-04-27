From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add toShellVars
Date: Wed, 27 Apr 2022 17:31:47 +0000
Message-ID: <170583.rc860078636@nixpkgs.nixlore.dev>
In-Reply-To: <170583.patch.535997fa52e1@nixpkgs.nixlore.dev>
References: <170583@nixpkgs.nixlore.dev> <170583.patch.535997fa52e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170583#discussion_r860078636
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -324,6 +325,65 @@ rec {
> [...]
> +     Strings are translated into POSIX sh-compatible code; lists and attribute sets
> +     assume a shell that understands Bash syntax (e.g. Bash or ZSH).
> +
> +     Type: string -> (string | listOf string | attrsOf string) -> string
> +
> +     Example:
> +       ''
> +         ${toShellVar foo "some string"}

```suggestion
         ${toShellVar "foo" "some string"}
```
