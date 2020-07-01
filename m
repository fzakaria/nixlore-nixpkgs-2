From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Wed, 01 Jul 2020 15:33:02 +0000
Message-ID: <91504.rc448446821@nixpkgs.nixlore.dev>
In-Reply-To: <91504.r440955024@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev> <91504.r440955024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#discussion_r448446821
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
> @@ -42,6 +42,7 @@ lib.makeScope pkgs.newScope (self: with self; {
>    evince = callPackage ./core/evince { }; # ToDo: dbus would prevent compilation, enable tests
>  
>    evolution-data-server = callPackage ./core/evolution-data-server { };
> +  evolution-ews = callPackage ./misc/evolution-ews { };

Could you move this straight to `pkgs/applications/networking/mailreaders/`. I am slowly disbanding the `gnome3` package set and evolution will be moved to `all-packages.nix` next.
