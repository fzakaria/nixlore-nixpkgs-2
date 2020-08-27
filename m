From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exult: 1.4.9rc1 -> 1.6
Date: Thu, 27 Aug 2020 20:59:17 +0000
Message-ID: <89364.rc478692267@nixpkgs.nixlore.dev>
In-Reply-To: <89364.rc478673890@nixpkgs.nixlore.dev>
References: <89364@nixpkgs.nixlore.dev> <89364.rc478673890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89364#discussion_r478692267
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/exult/default.nix b/pkgs/games/exult/default.nix
> @@ -7,32 +7,27 @@ let
> [...]
> -  name = "exult-1.4.9rc1";
> +  name = "exult-1.6";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/exult/${name}.tar.gz";
> -    sha256 = "0a03a2l3ji6h48n106d4w55l8v6lni1axniafnvvv5c5n3nz5bgd";
> +    sha256 = "1dm27qkxj30567zb70q4acddsizn0xyi3z87hg7lysxdkyv49s3s";
> +    # date = 2020-06-02T10:50:06-0400;

ah, IC. Not sure the next person will bump the timestamp if it's not you, so removing would be better IMHO
