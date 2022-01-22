From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Sat, 22 Jan 2022 22:59:44 +0000
Message-ID: <153228.rc790193411@nixpkgs.nixlore.dev>
In-Reply-To: <153228.rc786603238@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.rc786603238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r790193411
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16221,6 +16221,8 @@ with pkgs;
>  
>    double-conversion = callPackage ../development/libraries/double-conversion { };
>  
> +  doublecmd = callPackage ../applications/misc/double-commander { };

I'm still defaulting to GTK since the qt build takes about a minute to start up, no idea why.
