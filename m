From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ucblogo: init at 6.2.2
Date: Mon, 07 Aug 2023 21:37:49 +0000
Message-ID: <204748.rc1286405048@nixpkgs.nixlore.dev>
In-Reply-To: <204748.patch.1ca11a949da5@nixpkgs.nixlore.dev>
References: <204748@nixpkgs.nixlore.dev> <204748.patch.1ca11a949da5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204748#discussion_r1286405048
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38152,4 +38152,6 @@ with pkgs;
>    aitrack = libsForQt5.callPackage ../applications/misc/aitrack { };
>  
>    widevine-cdm = callPackage ../applications/networking/browsers/misc/widevine-cdm.nix { };
> +
> +  ucblogo = callPackage ../development/interpreters/ucblogo { };

Putting it on the bottom is nearly guaranteed to result in a merge conflict. I reccomend moving this attribute to a line somewhere in the middle of the file.
