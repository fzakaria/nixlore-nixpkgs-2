From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] thunderbird, thunderbird-bin: 68.10.0 -> 78.0 [High security fixes]
Date: Wed, 29 Jul 2020 03:19:47 +0000
Message-ID: <93227.rc462014054@nixpkgs.nixlore.dev>
In-Reply-To: <93227.rc461725101@nixpkgs.nixlore.dev>
References: <93227@nixpkgs.nixlore.dev> <93227.rc461725101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93227#discussion_r462014054
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -223,12 +221,9 @@ stdenv.mkDerivation rec {
> [...]
>      "--enable-js-shell"
>      "--enable-necko-wifi"
> -    "--enable-startup-notification"
>      "--enable-system-ffi"
>      "--enable-system-pixman"
> -    "--enable-system-sqlite"
>  
> -    "--disable-gconf"

Updated the commit message.
