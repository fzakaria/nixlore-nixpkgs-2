From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulture: init at 1.6
Date: Sat, 01 Aug 2020 22:28:30 +0000
Message-ID: <94396.rc464006326@nixpkgs.nixlore.dev>
In-Reply-To: <94396.patch.1d829d558592@nixpkgs.nixlore.dev>
References: <94396@nixpkgs.nixlore.dev> <94396.patch.1d829d558592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94396#discussion_r464006326
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7697,6 +7697,7 @@ in {
>  
>    rxv     = callPackage ../development/python-modules/rxv     { };
>  
> +  vulture = callPackage ../development/python-modules/vulture { };

please try to add this in a semi-sorted fashion. Appending to the end will cause merge conflicts to others who do the same.
