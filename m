From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fujprog: 4.6 -> 4.8
Date: Fri, 09 Oct 2020 14:40:43 +0000
Message-ID: <99995.rc502474572@nixpkgs.nixlore.dev>
In-Reply-To: <99995.rc502066479@nixpkgs.nixlore.dev>
References: <99995@nixpkgs.nixlore.dev> <99995.rc502066479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99995#discussion_r502474572
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/fujprog/default.nix b/pkgs/development/tools/misc/fujprog/default.nix
> @@ -25,13 +26,13 @@ stdenv.mkDerivation rec {
> [...]
>  
>    meta = with stdenv.lib; {
> -    description = "JTAG programmer for the ULX3S and ULX2S open hardware FPGA development boards.";
> +    description = "JTAG programmer for the ULX3S and ULX2S open hardware FPGA development boards";
>      homepage = "https://github.com/kost/fujprog";
>      license = licenses.bsd2;
>      maintainers = with maintainers; [ trepetti ];
> -    platforms = platforms.linux ++ platforms.darwin;

If the program supports Windows, I don't think it is a bid idea to leave this at `platforms.all`.
