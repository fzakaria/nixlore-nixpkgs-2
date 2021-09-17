From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] super-slicer.stable: 2.3.56.8 -> 2.3.56.9
Date: Fri, 17 Sep 2021 05:39:20 +0000
Message-ID: <136962.rc710765242@nixpkgs.nixlore.dev>
In-Reply-To: <136962.patch.17162cdbc0a5@nixpkgs.nixlore.dev>
References: <136962@nixpkgs.nixlore.dev> <136962.patch.17162cdbc0a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136962#discussion_r710765242
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -1,24 +1,27 @@
> [...]
> -      sha256 = "sha256-em0OgrcPaV2VYM8DpvtVJjgdojStMF/ROUEtZ8iLZfo=";
>        rev = version;
>        fetchSubmodules = true;
>      };
>  
>      # We don't need PS overrides anymore, and gcode-viewer is embedded in the binary.
>      postInstall = null;
> -    dontStrip = true;

Is there a reason to remove seperate debug symbols again?
