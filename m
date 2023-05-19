From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-openconnect: 1.2.8 -> 1.2.10
Date: Fri, 19 May 2023 12:30:13 +0000
Message-ID: <232649.rc1198905213@nixpkgs.nixlore.dev>
In-Reply-To: <232649.rc1198483812@nixpkgs.nixlore.dev>
References: <232649@nixpkgs.nixlore.dev> <232649.rc1198483812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232649#discussion_r1198905213
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/openconnect/default.nix b/pkgs/tools/networking/networkmanager/openconnect/default.nix
> @@ -42,8 +42,9 @@ stdenv.mkDerivation rec {
>      libxml2
>      openconnect
>      networkmanager
> -  ] ++ lib.optionals withGnome [
>      gtk3
> +    webkitgtk # non-optional, requires gtk3

Thanks for bringing that up, I didn't realise that 4.1 was also already packaged. Should've taken better care there, sorry.
