From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome: be pipewire by default
Date: Wed, 16 Mar 2022 13:21:09 +0000
Message-ID: <163075.rc828001593@nixpkgs.nixlore.dev>
In-Reply-To: <163075.rc823681406@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev> <163075.rc823681406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075#discussion_r828001593
X-GitHub-Login: Ekleog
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

Sorry if this looked like I was pointing fingers, I was mostly trying to say that a bluetooth device can be connected (afaiu) only to either pulseaudio or pipewire, and so having the two running at the same time on a single system can lead to hard-to-predict behavior :)
