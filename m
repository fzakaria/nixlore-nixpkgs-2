From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wizer: init at 1.4.0
Date: Mon, 01 Aug 2022 22:15:03 +0000
Message-ID: <184597.rc934959476@nixpkgs.nixlore.dev>
In-Reply-To: <184597.rc934768669@nixpkgs.nixlore.dev>
References: <184597@nixpkgs.nixlore.dev> <184597.rc934768669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184597#discussion_r934959476
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35751,6 +35751,8 @@ with pkgs;
>  
>    with-shell = callPackage ../applications/misc/with-shell { };
>  
> +  wizer = callPackage ../development/tools/wizer { };

Ah, fun, GitHub isn't letting me commit this for whatever reason. ("This diff has recently been updated. Refresh and try again." Refreshing does not work! Thank you GitHub.)

Do you mind committing this + squashing the changes? Thanks!
