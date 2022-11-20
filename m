From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove sleepyhead
Date: Sun, 20 Nov 2022 16:10:31 +0000
Message-ID: <202055.rc1027314442@nixpkgs.nixlore.dev>
In-Reply-To: <202055.patch.797e763ef19b@nixpkgs.nixlore.dev>
References: <202055@nixpkgs.nixlore.dev> <202055.patch.797e763ef19b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202055#discussion_r1027314442
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11456,9 +11456,6 @@ with pkgs;
>  
>    sleuthkit = callPackage ../tools/system/sleuthkit {};
>  
> -  # Not updated upstream since 2018, doesn't support qt newer than 5.12
> -  sleepyhead = libsForQt512.callPackage ../applications/misc/sleepyhead {};

Given that sleepyhead was forked into oscar, please add an entry on `aliases.nix` with an informative throw message.
