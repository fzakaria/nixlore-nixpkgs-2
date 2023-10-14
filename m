From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_18: drop
Date: Sat, 14 Oct 2023 12:05:50 +0000
Message-ID: <260632.rc1359347538@nixpkgs.nixlore.dev>
In-Reply-To: <260632.rc1359115063@nixpkgs.nixlore.dev>
References: <260632@nixpkgs.nixlore.dev> <260632.rc1359115063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260632#discussion_r1359347538
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
> @@ -1,196 +0,0 @@
> [...]
> -    (substituteAll {
> -      src = ./mailcap-1.17.patch;
> -      inherit mailcap;
> -    })
> -    # prepend the nix path to the zoneinfo files but also leave the original value for static binaries
> -    # that run outside a nix server
> -    (substituteAll {
> -      src = ./tzdata-1.17.patch;

Updated, thanks!
