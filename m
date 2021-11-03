From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGit{Hub,Lab}: add meta.changelog
Date: Wed, 03 Nov 2021 15:08:01 +0000
Message-ID: <144141.rc742039068@nixpkgs.nixlore.dev>
In-Reply-To: <144141.patch.b5bc1faf2e05@nixpkgs.nixlore.dev>
References: <144141@nixpkgs.nixlore.dev> <144141.patch.b5bc1faf2e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144141#discussion_r742039068
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/vmfs-tools/default.nix b/pkgs/tools/filesystems/vmfs-tools/default.nix
> @@ -34,6 +34,6 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ peterhoeg ];
>      license = licenses.gpl2;
>      platforms = platforms.linux;
> -    inherit (src.meta) homepage;
> +    inherit (src.meta) homepage changelog;

https://github.com/glandium/vmfs-tools/releases/tag/4ab76ef5b074bdf06e4b518ff6d50439de05ae7f


HTTP 404
