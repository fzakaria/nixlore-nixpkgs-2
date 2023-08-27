From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] listmonk: modify the 1.20 Go support patch
Date: Sun, 27 Aug 2023 22:32:22 +0000
Message-ID: <251819.rc1306732792@nixpkgs.nixlore.dev>
In-Reply-To: <251819.rc1306730067@nixpkgs.nixlore.dev>
References: <251819@nixpkgs.nixlore.dev> <251819.rc1306730067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251819#discussion_r1306732792
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/listmonk/default.nix b/pkgs/servers/mail/listmonk/default.nix
> @@ -12,8 +12,9 @@ buildGoModule rec {
> [...]
>  
>    patches = [
> +    # Ensure that listmonk supports Go 1.20
>      (fetchpatch {
> -      url = "https://github.com/knadh/listmonk/pull/1479.patch";
> +      url = "https://github.com/knadh/listmonk/commit/25513b81044803b104ada63c0be57a913960484e.patch";
>        hash = "sha256-SYACM8r+NgeSWn9VJV4+wkm+6s/MhNGwn5zyc2tw7FU=";
>      })

It has been merged though, so the question is rather: is this commit part of an release, no?
