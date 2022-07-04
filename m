From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcppt: 3.5.0 -> 4.2.1
Date: Mon, 04 Jul 2022 13:44:05 +0000
Message-ID: <179711.rc913019925@nixpkgs.nixlore.dev>
In-Reply-To: <179711.patch.3492b73572c3@nixpkgs.nixlore.dev>
References: <179711@nixpkgs.nixlore.dev> <179711.patch.3492b73572c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179711#discussion_r913019925
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fcppt/default.nix b/pkgs/development/libraries/fcppt/default.nix
> @@ -27,6 +27,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://fcppt.org";
>      license = licenses.boost;
>      maintainers = with maintainers; [ pmiddend ];
> -    platforms = platforms.linux;
> +    platforms = [ platforms.linux "x86_64-windows" ];

```suggestion
    platforms = platforms.linux ++ [ "x86_64-windows" ];
```
