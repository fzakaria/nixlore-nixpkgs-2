From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumpver: init at 2020.1107 + python.pkgs.lexid
Date: Tue, 24 Nov 2020 15:34:57 +0000
Message-ID: <104761.rc529644518@nixpkgs.nixlore.dev>
In-Reply-To: <104761.patch.025b6d50f569@nixpkgs.nixlore.dev>
References: <104761@nixpkgs.nixlore.dev> <104761.patch.025b6d50f569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104761#discussion_r529644518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10444,6 +10444,8 @@ in
>    };
>    purePackages = recurseIntoAttrs (callPackage ./pure-packages.nix {});
>  
> +  pycalver = callPackage ../applications/version-management/pycalver { };

This position is wrong. Around line 6667 should be right.
