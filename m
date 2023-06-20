From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: pin icu to 72, fix timezone issue
Date: Tue, 20 Jun 2023 09:38:54 +0000
Message-ID: <238700.rc1235010324@nixpkgs.nixlore.dev>
In-Reply-To: <238700.rc1235001169@nixpkgs.nixlore.dev>
References: <238700@nixpkgs.nixlore.dev> <238700.rc1235001169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238700#discussion_r1235010324
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -440,7 +440,7 @@ buildStdenv.mkDerivation ({
>      freetype
>      glib
>      gtk3
> -    icu
> +    icu72

yes, this is much better
