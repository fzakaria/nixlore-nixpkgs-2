From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansi-escape-sequences-cli: init at 0.1.4
Date: Fri, 27 Jan 2023 02:13:35 +0000
Message-ID: <212639.rc1088528647@nixpkgs.nixlore.dev>
In-Reply-To: <212639.patch.148dae7b4c90@nixpkgs.nixlore.dev>
References: <212639@nixpkgs.nixlore.dev> <212639.patch.148dae7b4c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212639#discussion_r1088528647
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ansi/default.nix b/pkgs/development/tools/ansi/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-KGPlNXkF16VdoOb3tg3nsQRdtgU83z7ibPy965bvvDk=";
> +  };
> +
> +  meta = with lib; {
> +    description = ''
> +      A CLI utility installed as "ansi" to quickly get ANSI escape sequences.";
> +    '';

```suggestion
    description = "Quickly get ANSI escape sequences";
```
