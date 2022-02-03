From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fcitx5*: update fcitx5 and its plugins
Date: Thu, 03 Feb 2022 09:52:53 +0000
Message-ID: <157954.rc798390825@nixpkgs.nixlore.dev>
In-Reply-To: <157954.patch.4460596db615@nixpkgs.nixlore.dev>
References: <157954@nixpkgs.nixlore.dev> <157954.patch.4460596db615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157954#discussion_r798390825
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
> @@ -31,13 +31,13 @@ in
> [...]
>  mkDerivation rec {
>    pname = "fcitx5-chinese-addons";
> -  version = "5.0.10";
> +  version = "5.0.11";
>  
>    src = fetchFromGitHub {
>      owner = "fcitx";
>      repo = "fcitx5-chinese-addons";

```suggestion
    repo = pname;
```
