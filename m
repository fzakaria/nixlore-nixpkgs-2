From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansi-escape-sequences-cli: init at 0.1.4
Date: Fri, 27 Jan 2023 02:13:47 +0000
Message-ID: <212639.rc1088528696@nixpkgs.nixlore.dev>
In-Reply-To: <212639.patch.148dae7b4c90@nixpkgs.nixlore.dev>
References: <212639@nixpkgs.nixlore.dev> <212639.patch.148dae7b4c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212639#discussion_r1088528696
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ansi/default.nix b/pkgs/development/tools/ansi/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = with lib; {
> +    description = ''
> +      A CLI utility installed as "ansi" to quickly get ANSI escape sequences.";
> +    '';
> +    longDescription = ''
> +      A CLI utility installed as "ansi" to quickly get ANSI escape sequences.
> +      Supports the most basic ones, like colors and styles as bold or italic.";

```suggestion
      Supports the most basic ones, like colors and styles as bold or italic.;
```
