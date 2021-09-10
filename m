From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notcurses: 2.3.8 -> 2.4.0
Date: Fri, 10 Sep 2021 07:25:11 +0000
Message-ID: <133203.rc705955709@nixpkgs.nixlore.dev>
In-Reply-To: <133203.patch.173a24fc5c9d@nixpkgs.nixlore.dev>
References: <133203@nixpkgs.nixlore.dev> <133203.patch.173a24fc5c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133203#discussion_r705955709
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/notcurses/default.nix b/pkgs/development/libraries/notcurses/default.nix
> @@ -12,8 +12,11 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> +let
> +  version = "2.4.0";
> +in

```suggestion
```
