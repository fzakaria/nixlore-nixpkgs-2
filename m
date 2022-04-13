From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] go1.16: remove
Date: Wed, 13 Apr 2022 13:06:20 +0000
Message-ID: <168480.rc849460340@nixpkgs.nixlore.dev>
In-Reply-To: <168480.patch.ceebedb1dbf3@nixpkgs.nixlore.dev>
References: <168480@nixpkgs.nixlore.dev> <168480.patch.ceebedb1dbf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168480#discussion_r849460340
X-GitHub-Login: endocrimes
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

we should wait for a release or use an untagged commit - randomly pulling in patches sucks for everyone.
