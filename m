From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpng_apng: drop
Date: Tue, 22 Mar 2022 09:42:46 +0000
Message-ID: <165171.rc831965474@nixpkgs.nixlore.dev>
In-Reply-To: <165171.rc831626941@nixpkgs.nixlore.dev>
References: <165171@nixpkgs.nixlore.dev> <165171.rc831626941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165171#discussion_r831965474
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -600,6 +600,7 @@ mapAliases ({
>    liblrdf = throw "'liblrdf' has been renamed to/replaced by 'lrdf'"; # Converted to throw 2022-02-22
>    libmsgpack = throw "'libmsgpack' has been renamed to/replaced by 'msgpack'"; # Converted to throw 2022-02-22
>    libosmpbf = throw "libosmpbf was removed because it is no longer required by osrm-backend";
> +  libpng_apng = libpng; # Added 2021-03-21

The throw helps people to move expressions to the new one and over time avoids legacy code.
