From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Fri, 20 Aug 2021 15:26:14 +0000
Message-ID: <130380.rc693033364@nixpkgs.nixlore.dev>
In-Reply-To: <130380.rc692905073@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.rc692905073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r693033364
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -88,9 +88,7 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    gnome-settings-daemon = callPackage ./core/gnome-settings-daemon { };
>  
> -  # Pantheon is using ubuntu and elementary's patchset due to reasons
> -  # explained here -> https://github.com/elementary/greeter/issues/92#issuecomment-376215614
> -  # Take note of "I am holding off on "fixing" this bug for as long as possible."
> +  # Using 3.38 to match Mutter used in Pantheon

will test now on my system
