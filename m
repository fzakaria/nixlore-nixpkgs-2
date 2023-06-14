From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kamilalisp: init at 0.2
Date: Wed, 14 Jun 2023 01:06:40 +0000
Message-ID: <236816.rc1228854634@nixpkgs.nixlore.dev>
In-Reply-To: <236816.patch.71aa630ef6ed@nixpkgs.nixlore.dev>
References: <236816@nixpkgs.nixlore.dev> <236816.patch.71aa630ef6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236816#discussion_r1228854634
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/kamilalisp/default.nix b/pkgs/development/interpreters/kamilalisp/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      --set _JAVA_AWT_WM_NONREPARENTING 1
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/kspalaiologos/kamilalisp";
> +    description = "A functional, flexible, and concise Lisp.";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.all;

```suggestion
    inherit (jre.meta) platforms;
```
