From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundationdb60: fix build
Date: Wed, 24 Feb 2021 03:54:47 +0000
Message-ID: <114159.rc581600644@nixpkgs.nixlore.dev>
In-Reply-To: <114159.rc581443495@nixpkgs.nixlore.dev>
References: <114159@nixpkgs.nixlore.dev> <114159.rc581443495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114159#discussion_r581600644
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
> @@ -69,6 +69,7 @@ in with builtins; {
>  
>      patches = [
>        ./patches/ldflags-6.0.patch
> +      ./patches/misc-fixes-6.0.patch

Renamed to `include-fixes-6.0.patch` and added some description into the commit message. Is it good enough?
