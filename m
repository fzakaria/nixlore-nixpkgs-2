From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminus: remove
Date: Fri, 20 Aug 2021 20:46:12 +0000
Message-ID: <134974.rc693210038@nixpkgs.nixlore.dev>
In-Reply-To: <134974.patch.42fed6ea82b1@nixpkgs.nixlore.dev>
References: <134974@nixpkgs.nixlore.dev> <134974.patch.42fed6ea82b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134974#discussion_r693210038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1012,8 +1012,6 @@ with pkgs;
>  
>    terminator = callPackage ../applications/terminal-emulators/terminator { };
>  
> -  terminus = callPackage ../applications/terminal-emulators/terminus { };

Please add an alias to aliases.nix.
