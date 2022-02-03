From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fcitx5*: update fcitx5 and its plugins
Date: Thu, 03 Feb 2022 09:53:18 +0000
Message-ID: <157954.rc798391170@nixpkgs.nixlore.dev>
In-Reply-To: <157954.patch.c1ae861a506b@nixpkgs.nixlore.dev>
References: <157954@nixpkgs.nixlore.dev> <157954.patch.c1ae861a506b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157954#discussion_r798391170
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix
> @@ -10,13 +10,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "fcitx5-lua";
> -  version = "5.0.5";
> +  version = "5.0.6";
>  
>    src = fetchFromGitHub {
>      owner = "fcitx";
>      repo = "fcitx5-lua";


```suggestion
    repo = pname;
```
