From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feroxbuster: init at 2.6.1
Date: Sat, 12 Mar 2022 21:13:41 +0000
Message-ID: <163518.rc825351611@nixpkgs.nixlore.dev>
In-Reply-To: <163518.patch.ed99c5e04633@nixpkgs.nixlore.dev>
References: <163518@nixpkgs.nixlore.dev> <163518.patch.ed99c5e04633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163518#discussion_r825351611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/feroxbuster/default.nix b/pkgs/tools/security/feroxbuster/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ] ++ lib.optional stdenv.isDarwin [

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
```
