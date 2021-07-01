From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rotate-backups: move out of pythonPackages
Date: Thu, 01 Jul 2021 17:36:55 +0000
Message-ID: <128898.rc662476830@nixpkgs.nixlore.dev>
In-Reply-To: <128898.patch.9e0681d28fd4@nixpkgs.nixlore.dev>
References: <128898@nixpkgs.nixlore.dev> <128898.patch.9e0681d28fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128898#discussion_r662476830
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7624,8 +7624,6 @@ in {
>  
>    ropper = callPackage ../development/python-modules/ropper { };
>  
> -  rotate-backups = callPackage ../tools/backup/rotate-backups { };

please make an entry in `pkgs/top-level/python-aliases.nix`
