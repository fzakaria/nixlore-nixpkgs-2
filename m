From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] go1.16: remove
Date: Wed, 13 Apr 2022 17:15:06 +0000
Message-ID: <168480.rc849717865@nixpkgs.nixlore.dev>
In-Reply-To: <168480.rc849460340@nixpkgs.nixlore.dev>
References: <168480@nixpkgs.nixlore.dev> <168480.rc849460340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168480#discussion_r849717865
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sampler/default.nix b/pkgs/applications/misc/sampler/default.nix
> @@ -11,7 +11,15 @@ buildGoModule rec {
>      sha256 = "1lanighxhnn28dfzils7i55zgxbw2abd6y723mq7x9wg1aa2bd0z";
>    };
>  
> -  vendorSha256 = "04nywhkil5xkipcibrp6vi63rfcvqgv7yxbxmmrhqys2cdxfvazv";
> +  patches = [

There isn't one, yet. We can wait, but then we'll need to keep this EOL go release around.
