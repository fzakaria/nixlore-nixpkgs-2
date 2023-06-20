From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Tue, 20 Jun 2023 13:23:18 +0000
Message-ID: <185825.rc1235262784@nixpkgs.nixlore.dev>
In-Reply-To: <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r1235262784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/generic.nix b/pkgs/games/fteqw/generic.nix
> @@ -0,0 +1,55 @@
> [...]
> +, buildInputs
> +, nativeBuildInputs ? []
> +, postFixup ? ""
> +, description
> +, ... }@args:
> +
> +with args;
> +

```suggestion
```
please prefix relevant variables instead
