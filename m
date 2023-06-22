From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libmongo-client: drop as upstream has gone
Date: Thu, 22 Jun 2023 09:23:28 +0000
Message-ID: <239142.rc1238254569@nixpkgs.nixlore.dev>
In-Reply-To: <239142.patch.485f278c558b@nixpkgs.nixlore.dev>
References: <239142@nixpkgs.nixlore.dev> <239142.patch.485f278c558b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239142#discussion_r1238254569
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -879,6 +879,7 @@ mapAliases ({
>    liblastfm = libsForQt5.liblastfm; # Added 2020-06-14
>    liblrdf = throw "'liblrdf' has been renamed to/replaced by 'lrdf'"; # Converted to throw 2022-02-22
>    libmicrohttpd_0_9_70 = throw "'libmicrohttpd_0_9_70' has been removed because it is insecure, and has been replaced by 'libmicrohttpd_0_9_69' and 'libmicrohttpd_0_9_71'"; # Added 2022-10-10
> +  libmongo-client = throw "'libmongo-client' has been removed, upstream gone";

You forgot to set the date.
