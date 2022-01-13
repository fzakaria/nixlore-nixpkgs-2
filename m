From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: 8.0.1 -> 8.1.0
Date: Thu, 13 Jan 2022 00:11:09 +0000
Message-ID: <154797.rc783535557@nixpkgs.nixlore.dev>
In-Reply-To: <154797.patch.f6d7ee186183@nixpkgs.nixlore.dev>
References: <154797@nixpkgs.nixlore.dev> <154797.patch.f6d7ee186183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154797#discussion_r783535557
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/8.nix b/pkgs/applications/networking/cisco-packet-tracer/8.nix
> @@ -27,16 +27,16 @@
> [...]
>      name = "PacketTracer8Drv";
>      inherit version;
>  
>      dontUnpack = true;
>      src = requireFile {
> -      name = "CiscoPacketTracer_${builtins.replaceStrings ["."] [""] version}_Ubuntu_64bit.deb";
> -      sha256 = "77a25351b016faed7c78959819c16c7013caa89c6b1872cb888cd96edd259140";
> +      name = "Cisco_Packet_Tracer_${builtins.replaceStrings ["."] [""] version}_Ubuntu_64bit.deb";

The original filename is `CiscoPacketTracer_810_Ubuntu_64bit.deb`

Just importing with a different name doesn't work here. I've had to rename the file to make nix accept it and proceed to build
