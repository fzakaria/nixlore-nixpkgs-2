From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-solanum: init at 3.0.1
Date: Sat, 05 Mar 2022 14:24:50 +0000
Message-ID: <162862.rc820109690@nixpkgs.nixlore.dev>
In-Reply-To: <162862.rc820107592@nixpkgs.nixlore.dev>
References: <162862@nixpkgs.nixlore.dev> <162862.rc820107592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162862#discussion_r820109690
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -277,6 +277,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    pomodoro = callPackage ./misc/pomodoro { };
>  
> +  solanum = callPackage ./misc/solanum { };

I saw pomodoro is here so I followed it. There is already a solanum, should I rename this one as gnome-solanum?
