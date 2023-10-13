From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redpanda: unbreak client and mark server as broken
Date: Fri, 13 Oct 2023 11:49:44 +0000
Message-ID: <260872.rc1358156678@nixpkgs.nixlore.dev>
In-Reply-To: <260872.patch.1f731e1625b1@nixpkgs.nixlore.dev>
References: <260872@nixpkgs.nixlore.dev> <260872.patch.1f731e1625b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260872#discussion_r1358156678
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12615,9 +12615,9 @@ with pkgs;
>  
>    redmine = callPackage ../applications/version-management/redmine { };
>  
> -  redpanda = callPackage ../servers/redpanda { };
> +  redpanda-client = callPackage ../servers/redpanda { };

Should prolly get an entry to `pkgs/top-level/aliases.nix`.
