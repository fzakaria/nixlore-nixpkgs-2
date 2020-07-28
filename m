From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] thunderbird, thunderbird-bin: 68.10.0 -> 78.0 [High security fixes]
Date: Tue, 28 Jul 2020 16:46:40 +0000
Message-ID: <93227.rc461725101@nixpkgs.nixlore.dev>
In-Reply-To: <93227.patch.60977e8d88ad@nixpkgs.nixlore.dev>
References: <93227@nixpkgs.nixlore.dev> <93227.patch.60977e8d88ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93227#discussion_r461725101
X-GitHub-Login: vcunat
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



Can we mention somewhere why these options were removed? (in the commit message perhaps)
