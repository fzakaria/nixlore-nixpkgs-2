From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: 2.3.56.5 -> 2.3.56.8
Date: Sat, 21 Aug 2021 10:01:19 +0000
Message-ID: <130028.rc693334230@nixpkgs.nixlore.dev>
In-Reply-To: <130028.rc686902898@nixpkgs.nixlore.dev>
References: <130028@nixpkgs.nixlore.dev> <130028.rc686902898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130028#discussion_r693334230
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -10,17 +10,20 @@ let
> [...]
> -      sha256 = "sha256-Gg+LT1YKyUGNJE9XvWE1LSlIQ6Vq5GfVBTUw/A7Qx7E=";
> +      sha256 = "sha256-W+0lbwWoaqaKqUWyFdETi6F/5dMfad+aUhNohG7O+Mg=";
>        rev = version;
>        fetchSubmodules = true;
>      };
>  
>      # We don't need PS overrides anymore, and gcode-viewer is embedded in the binary.
>      postInstall = null;

I need to disable it somehow — prusa-slicer derivation I override contain postInstall incompatible with mine
