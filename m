From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome: be pipewire by default
Date: Tue, 15 Mar 2022 20:32:36 +0000
Message-ID: <163075.rc827386486@nixpkgs.nixlore.dev>
In-Reply-To: <163075.rc823681406@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev> <163075.rc823681406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075#discussion_r827386486
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -166,7 +166,7 @@ in
>          # Enable CUPS to print documents.
>          # services.printing.enable = true;
>  
> -        # Enable sound.
> +        # Enable sound (may be already enabled by a desktop manager like gnome).

Until the WirePlumber switch, it was possible to use PipeWire only for remote access, with PulseAudio as the sound server. Any Bluetooth issues were most likely caused by PulseAudio, not PipeWire.
