From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netcat-openbsd: init at 1.218-5
Date: Sun, 08 May 2022 21:17:07 +0000
Message-ID: <171953.rc867542715@nixpkgs.nixlore.dev>
In-Reply-To: <171953.rc867521794@nixpkgs.nixlore.dev>
References: <171953@nixpkgs.nixlore.dev> <171953.rc867521794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171953#discussion_r867542715
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -850,7 +850,6 @@ mapAliases ({
>    navit = throw "navit has been removed from nixpkgs, due to being unmaintained"; # Added 2021-06-07
>    ncat = throw "'ncat' has been renamed to/replaced by 'nmap'"; # Converted to throw 2022-02-22
>    neap = throw "neap was removed from nixpkgs, as it relies on python2"; # Added 2022-01-12
> -  netcat-openbsd = throw "'netcat-openbsd' has been renamed to/replaced by 'libressl.nc'"; # Converted to throw 2022-02-22

https://github.com/NixOS/nixpkgs/pull/39634
