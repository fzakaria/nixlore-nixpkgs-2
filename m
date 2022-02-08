From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Tue, 08 Feb 2022 21:26:34 +0000
Message-ID: <158034.rc802072171@nixpkgs.nixlore.dev>
In-Reply-To: <158034.rc802053990@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev> <158034.rc802053990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#discussion_r802072171
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/wordlist.nix b/nixos/modules/misc/wordlist.nix
> @@ -0,0 +1,50 @@
> [...]
> +      default = {
> +        WORDLIST = [ "${pkgs.scowl}/share/dict/words.txt" ];
> +      };
> +
> +      defaultText = literalExpression ''{
> +        WORDLIST = [ "''${pkgs.scowl}/share/dict/words.txt" ];
> +      };
> +      '';

oh dang, thanks for the catch, I thought I had fixed all of these errors after the last time you pointed this out.
