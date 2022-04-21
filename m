From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles: cleanup
Date: Thu, 21 Apr 2022 00:06:00 +0000
Message-ID: <169136.rc854663012@nixpkgs.nixlore.dev>
In-Reply-To: <169136.rc852134621@nixpkgs.nixlore.dev>
References: <169136@nixpkgs.nixlore.dev> <169136.rc852134621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169136#discussion_r854663012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -89,22 +91,10 @@ python3Packages.buildPythonApplication rec {
> [...]
>    preFixup = ''
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>    '';
>  
> -  passthru = {
> -    updateScript = ./update.py;
> -  };
> -

> I see only automatic updates for packages with passthru.UpdateScript

Thats wrong. None of my packages have that and still get auto updates from r-rynatm.

---

Take https://github.com/NixOS/nixpkgs/pull/163257 for an example. No passthru, no updater script and it still works.
