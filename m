From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-2048: init at 3.38.2
Date: Thu, 27 Jan 2022 10:04:59 +0000
Message-ID: <156978.rc793445927@nixpkgs.nixlore.dev>
In-Reply-To: <156978@nixpkgs.nixlore.dev>
References: <156978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156978#discussion_r793445927
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -219,6 +219,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    four-in-a-row = callPackage ./games/four-in-a-row { };
>  
> +  gnome-2048 = callPackage ./games/gnome-2048 { };

New GNOME packages should go to `all-packages.nix`.
