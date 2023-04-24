From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmh: init at 1.7.1
Date: Mon, 24 Apr 2023 02:45:13 +0000
Message-ID: <208848.rc1174731386@nixpkgs.nixlore.dev>
In-Reply-To: <208848.patch.26ecc0c359f6@nixpkgs.nixlore.dev>
References: <208848@nixpkgs.nixlore.dev> <208848.patch.26ecc0c359f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208848#discussion_r1174731386
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nmh/default.nix b/pkgs/tools/networking/nmh/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +, ncurses
> +, openssl
> +, readline
> +, runtimeShell
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +

```suggestion
```
