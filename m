From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orz: init at 1.6.2
Date: Thu, 16 Mar 2023 16:41:53 +0000
Message-ID: <221360.rc1139033790@nixpkgs.nixlore.dev>
In-Reply-To: <221360.rc1139029156@nixpkgs.nixlore.dev>
References: <221360@nixpkgs.nixlore.dev> <221360.rc1139029156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221360#discussion_r1139033790
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/orz/default.nix b/pkgs/tools/compression/orz/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    cbindgen -o $dev/include/orz.h
> +
> +    mkdir -p $lib
> +    mv $out/lib "$lib"
> +  '';
> +
> +  meta = with lib; {
> +    description = "a high performance, general purpose data compressor written in rust";

> Sorry about the nitpick.

nah don't be sorry. thank you for pointing this out
