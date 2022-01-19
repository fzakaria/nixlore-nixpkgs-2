From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airtame: remove
Date: Wed, 19 Jan 2022 00:28:22 +0000
Message-ID: <155539.rc787256332@nixpkgs.nixlore.dev>
In-Reply-To: <155539.patch.3c457c542dce@nixpkgs.nixlore.dev>
References: <155539@nixpkgs.nixlore.dev> <155539.patch.3c457c542dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155539#discussion_r787256332
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -972,8 +972,6 @@ with pkgs;
>  
>    airspyhf = callPackage ../applications/radio/airspyhf { };
>  
> -  airtame = callPackage ../applications/misc/airtame { };

Can you add an alias on `pkgs/top-level/aliases.nix` with an explanation of its removal?
