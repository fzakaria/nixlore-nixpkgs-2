From: "aaschmid" <aaschmid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: init at 0.2.2
Date: Sun, 12 Dec 2021 07:57:46 +0000
Message-ID: <150282.rc767237548@nixpkgs.nixlore.dev>
In-Reply-To: <150282.rc767214999@nixpkgs.nixlore.dev>
References: <150282@nixpkgs.nixlore.dev> <150282.rc767214999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150282#discussion_r767237548
X-GitHub-Login: aaschmid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, installShellFiles
> +, go

I assume `go` would be configurable anyway due to `buildGoModule` even though I haven't found an example scanning in `all-packages.nix`, right?

Edit: tried it and doesn't work. How would a customization possible though? Or is it preferred to build that only if required?
