From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildbot: 2.8.4-> 2.9.2
Date: Sat, 05 Dec 2020 09:42:00 +0000
Message-ID: <105935.rc536616893@nixpkgs.nixlore.dev>
In-Reply-To: <105935.patch.920f970a5a77@nixpkgs.nixlore.dev>
References: <105935@nixpkgs.nixlore.dev> <105935.patch.920f970a5a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105935#discussion_r536616893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5181,8 +5181,6 @@ in {
>  
>    pyipp = callPackage ../development/python-modules/pyipp { };
>  
> -  pyjade = callPackage ../development/python-modules/pyjade { };

Do we need to add an alias which throws the removal?
