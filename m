From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Tue, 23 Aug 2022 13:59:44 +0000
Message-ID: <137003.rc952667137@nixpkgs.nixlore.dev>
In-Reply-To: <137003.patch.c84f3a33b4cb@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev> <137003.patch.c84f3a33b4cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r952667137
X-GitHub-Login: cleeyv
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

The configs added through this option do not seem to get implemented by the module. I will propose a fix below.
