From: "usrfriendly" <usrfriendly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enyo-launcher: 2.0.2 -> 2.0.5, renamed from enyo-doom
Date: Fri, 09 Sep 2022 15:33:11 +0000
Message-ID: <188557.rc967210633@nixpkgs.nixlore.dev>
In-Reply-To: <188557.rc966379742@nixpkgs.nixlore.dev>
References: <188557@nixpkgs.nixlore.dev> <188557.rc966379742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188557#discussion_r967210633
X-GitHub-Login: usrfriendly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32838,6 +32838,8 @@ with pkgs;
>    endless-sky = callPackage ../games/endless-sky { };
>  
>    enyo-doom = libsForQt5.callPackage ../games/enyo-doom { };

I seem to have wandered in over my head, so I'll ask what to do before I push anything:

I'll remove the enyo-doom folder, as enyo-launcher is replacing it and add an alias to pkgs/toplevel/aliases.nix

I would assume, based on what exists, the alias would be:

```enyo-doom: throw "enyo-doom has been renamed to/replaced by enyo-launcher"; # Added 9/9/2022```, and I assume amend the commit that adds enyo-launcher commit to integrate the deletion/alias?

Would I need some way to link enyo-doom to enyo-launcher, or is that it?
