From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Sat, 10 Sep 2022 18:19:26 +0000
Message-ID: <190682.rc967686521@nixpkgs.nixlore.dev>
In-Reply-To: <190682.patch.0650000314d6@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.patch.0650000314d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r967686521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    # better supported so we don't offer a choice here.
> +    ++ lib.optional xmlSupport libxml2
> +    # NB: LD also supports gnutls as a backend. I'm unconvinced we need a toggle
> +    # here and so default to openssl.
> +    ++ lib.optional tlsSupport openssl
> +    ++ lib.optional pythonSupport pythonSupportVersion;
> +  # On Darwin we need to include libiconv explicitly or there will be build errors
> +  # about missing symbols.

```suggestion

```
