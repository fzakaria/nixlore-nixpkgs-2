From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epub-thumbnailer: init unstable-2022-02-10
Date: Sun, 24 Apr 2022 01:15:43 +0000
Message-ID: <169883.rc857051040@nixpkgs.nixlore.dev>
In-Reply-To: <169883.rc856876458@nixpkgs.nixlore.dev>
References: <169883@nixpkgs.nixlore.dev> <169883.rc856876458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169883#discussion_r857051040
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5295,6 +5295,8 @@ with pkgs;
>  
>    epubcheck = callPackage ../tools/text/epubcheck { };
>  
> +  epub-thumbnailer = callPackage ../tools/graphics/epub-thumbnailer { };

hm lemme try, I didn't even know about this option.
