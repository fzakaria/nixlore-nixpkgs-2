From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkShell: make it buildable
Date: Sun, 02 Jan 2022 14:51:36 +0000
Message-ID: <153194.rc777219812@nixpkgs.nixlore.dev>
In-Reply-To: <153194.patch.8cce3eaccdbe@nixpkgs.nixlore.dev>
References: <153194@nixpkgs.nixlore.dev> <153194.patch.8cce3eaccdbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153194#discussion_r777219812
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/mkshell.section.md b/doc/builders/special/mkshell.section.md
> @@ -1,17 +1,37 @@
> [...]
>  }
>  ```
> +
> +## Attributes
> +
> +* `name` (default: `nix-shell`). Set the name of the derivation.
> +* `packages` (default: `[]`). Add build dependencies to the `nix-shell` environment.
> +* `inputsFrom` (default: `[]`). Add build dependencies of the dependencies to the `nix-shell` environment.

```suggestion
* `inputsFrom` (default: `[]`). Add build dependencies of the listed derivations to the `nix-shell` environment.
```
