From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: update ruby package blurhash
Date: Tue, 28 Mar 2023 19:43:10 +0000
Message-ID: <223547.rc1151079703@nixpkgs.nixlore.dev>
In-Reply-To: <223547.rc1150623030@nixpkgs.nixlore.dev>
References: <223547@nixpkgs.nixlore.dev> <223547.rc1150623030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223547#discussion_r1151079703
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
> @@ -1,11 +1,16 @@
> [...]
>      sha256 = "1c0mxz45pkgmyw81z025n1ps1dkdq92337h7sd865w2fbgmzg50l";
>    };
>  in applyPatches {
>    inherit src;
> -  patches = [];
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/mastodon/mastodon/commit/61b069b20ef6977703721ae44ae8a68be6bb0992.patch";

Fixed.
