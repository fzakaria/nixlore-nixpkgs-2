From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: add a few extra things by default
Date: Fri, 03 Jun 2022 16:08:12 +0000
Message-ID: <175738.rc889116805@nixpkgs.nixlore.dev>
In-Reply-To: <175738.rc889041312@nixpkgs.nixlore.dev>
References: <175738@nixpkgs.nixlore.dev> <175738.rc889041312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175738#discussion_r889116805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -344,6 +344,7 @@ in
>  
>            qtvirtualkeyboard
>  
> +          qt5.qttools

That is for now fixed by wrapping. see https://github.com/NixOS/nixpkgs/search?q=qdbus
