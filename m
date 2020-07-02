From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Thu, 02 Jul 2020 11:05:45 +0000
Message-ID: <91504.rc448923642@nixpkgs.nixlore.dev>
In-Reply-To: <91504.rc448446821@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev> <91504.rc448446821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#discussion_r448923642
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

I think `pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix` makes sense. Especially if we package other extensions in the future.
