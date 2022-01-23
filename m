From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Sun, 23 Jan 2022 15:25:55 +0000
Message-ID: <153228.rc790291978@nixpkgs.nixlore.dev>
In-Reply-To: <153228.rc786603238@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.rc786603238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r790291978
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16221,6 +16221,8 @@ with pkgs;
>  
>    double-conversion = callPackage ../development/libraries/double-conversion { };
>  
> +  doublecmd = callPackage ../applications/misc/double-commander { };

That's strange, I have no such problem, doublecmd-qt starts with no delay for me.
