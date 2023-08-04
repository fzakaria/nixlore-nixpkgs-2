From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Fri, 04 Aug 2023 12:00:33 +0000
Message-ID: <246923.rc1284336286@nixpkgs.nixlore.dev>
In-Reply-To: <246923.rc1284330366@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.rc1284330366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1284336286
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -36,28 +37,35 @@ in {
>            configuration options used for the package.
>          '';
>        };
> +
> +      extraConfig = lib.mkOption {

I'm thinking about implementing something adhere to rfc42. Is that a good idea?
