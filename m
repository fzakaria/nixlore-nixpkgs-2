From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghcjs: init at 8.10.7
Date: Tue, 14 Sep 2021 16:43:52 +0000
Message-ID: <137066.rc708453566@nixpkgs.nixlore.dev>
In-Reply-To: <137066@nixpkgs.nixlore.dev>
References: <137066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137066#discussion_r708453566
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghcjs-ng/8.10/default.nix b/pkgs/development/compilers/ghcjs-ng/8.10/default.nix
> @@ -12,20 +12,23 @@
>  , makeWrapper
>  , xorg
>  , gmp
> -, pkg-config

nit: this should stay `pkg-config`
