From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] listmonk: modify the 1.20 Go support patch
Date: Sun, 27 Aug 2023 22:09:39 +0000
Message-ID: <251819.rc1306730067@nixpkgs.nixlore.dev>
In-Reply-To: <251819.patch.1c37010b1e5d@nixpkgs.nixlore.dev>
References: <251819@nixpkgs.nixlore.dev> <251819.patch.1c37010b1e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251819#discussion_r1306730067
X-GitHub-Login: Janik-Haag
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

I think adding the pr number or a link to the pr might be a good idea so it's easier for people to figure out that they can omit the patch when they update the package.
