From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell: 8.0.30 -> 8.0.31
Date: Tue, 08 Nov 2022 01:21:35 +0000
Message-ID: <200006.rc1016052584@nixpkgs.nixlore.dev>
In-Reply-To: <200006.patch.2e02063e2584@nixpkgs.nixlore.dev>
References: <200006@nixpkgs.nixlore.dev> <200006.patch.2e02063e2584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200006#discussion_r1016052584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/default.nix b/pkgs/development/tools/mysql-shell/default.nix
> @@ -123,5 +126,6 @@ stdenv.mkDerivation rec{
>      license = licenses.gpl2;
>      maintainers = with maintainers; [ aaronjheng ];
>      mainProgram = "mysqlsh";
> +    broken = stdenv.isDarwin; # V8 is broken on Darwin.

```suggestion
```
Is this already included in the inputs? Then we don't need this here.
