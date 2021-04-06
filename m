From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest-randomly: 3.5.0 -> 3.6.0
Date: Tue, 06 Apr 2021 22:12:24 +0000
Message-ID: <118588.rc608213540@nixpkgs.nixlore.dev>
In-Reply-To: <118588.rc607150311@nixpkgs.nixlore.dev>
References: <118588@nixpkgs.nixlore.dev> <118588.rc607150311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118588#discussion_r608213540
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -896,6 +896,8 @@ in {
>  
>    backports-datetime-fromisoformat = callPackage ../development/python-modules/backports-datetime-fromisoformat { };
>  
> +  backports_entry-points-selectable = callPackage ../development/python-modules/backports_entry-points-selectable { };

Renamed the package, not sure if it is the wisest policy observing PEP503 for upstream packages that don't, but eh.
