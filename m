From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Thu, 25 Aug 2022 08:54:59 +0000
Message-ID: <137003.rc954697119@nixpkgs.nixlore.dev>
In-Reply-To: <137003.rc952667137@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev> <137003.rc952667137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r954697119
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jigasi.nix b/nixos/modules/services/networking/jigasi.nix
> @@ -0,0 +1,237 @@
> [...]
> +        <literal>JIGASI_SIPUSER</literal>,
> +        <literal>JIGASI_SIPPWD</literal>,
> +        <literal>JIGASI_SIPSERVER</literal> and
> +        <literal>JIGASI_SIPPORT</literal>.
> +      '';
> +    };
> +
> +    config = mkOption {

Thank you for taking a look! I will pick your changes and try to rebase against master.
