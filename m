From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Mon, 09 Nov 2020 16:01:10 +0000
Message-ID: <102662.rc519924437@nixpkgs.nixlore.dev>
In-Reply-To: <102662.rc519671234@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev> <102662.rc519671234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#discussion_r519924437
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -332,5 +332,6 @@ stdenv.mkDerivation rec {
>      ];
>      platforms = platforms.linux;
>      license = licenses.mpl20;
> +    timeout = 28800; # eight hours

I don't think thunderbird can cause a mass rebuild in any case.  I'll try asking on the source of all this: https://github.com/NixOS/nixpkgs/pull/96767#issuecomment-724104413
