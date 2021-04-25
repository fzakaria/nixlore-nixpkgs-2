From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sun, 25 Apr 2021 12:48:23 +0000
Message-ID: <119719.rc619811003@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc619718308@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc619718308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r619811003
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/seafile-shared/default.nix b/pkgs/misc/seafile-shared/default.nix
> @@ -39,13 +39,12 @@ stdenv.mkDerivation rec {
>    ];
>  
>    configureFlags = [
> -    "--disable-server"
> -    "--disable-console"
>      "--with-python3"

Even better: the server part is unused so we just had to enable CLI client.
