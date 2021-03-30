From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion19: drop
Date: Tue, 30 Mar 2021 23:20:27 +0000
Message-ID: <118101.rc604492626@nixpkgs.nixlore.dev>
In-Reply-To: <118101.patch.550e69b7454c@nixpkgs.nixlore.dev>
References: <118101@nixpkgs.nixlore.dev> <118101.patch.550e69b7454c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118101#discussion_r604492626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25636,7 +25636,7 @@ in
>      sublime-merge-dev;
>  
>    inherit (callPackages ../applications/version-management/subversion { sasl = cyrus_sasl; })
> -    subversion19 subversion_1_10 subversion;

Please add an alias to aliases.nix.
