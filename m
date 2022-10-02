From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owofetch: init at 0.3.1
Date: Sun, 02 Oct 2022 14:13:31 +0000
Message-ID: <194070.rc985245805@nixpkgs.nixlore.dev>
In-Reply-To: <194070.patch.ace9a4895445@nixpkgs.nixlore.dev>
References: <194070@nixpkgs.nixlore.dev> <194070.patch.ace9a4895445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194070#discussion_r985245805
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37367,4 +37367,6 @@ with pkgs;
>    swaysettings = callPackage ../applications/misc/swaysettings { };
>  
>    aitrack = libsForQt5.callPackage ../applications/misc/aitrack { };
> +
> +  owofetch = callPackage ../tools/misc/owofetch { };

Generally this list is alphabetical, not sure why it falls apart at the bottom :thinking: 

This should be moved under `owamp = callPackage ../applications/networking/owamp { };`
