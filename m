From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Tue, 06 Apr 2021 08:45:34 +0000
Message-ID: <108366.rc607657916@nixpkgs.nixlore.dev>
In-Reply-To: <108366.rc607377533@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.rc607377533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607657916
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12465,6 +12467,7 @@ in
>  
>    abseil-cpp = callPackage ../development/libraries/abseil-cpp { };
>  
> +  accountsservice_0642 = callPackage ../development/libraries/accountsservice/0.6.42.nix { };

Current version in Nixpkgs is 0.6.55, naming it 0.6.nix would suggest that 0.6.42 needs to be updated still.
