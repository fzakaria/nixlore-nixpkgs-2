From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: init at 0.2.2
Date: Sat, 11 Dec 2021 18:00:06 +0000
Message-ID: <150282.rc767178260@nixpkgs.nixlore.dev>
In-Reply-To: <150282.patch.c6a47ceb9254@nixpkgs.nixlore.dev>
References: <150282@nixpkgs.nixlore.dev> <150282.patch.c6a47ceb9254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150282#discussion_r767178260
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  lib
> +  , buildGoModule
> +  , fetchFromGitHub
> +  , installShellFiles
> +  , go
> +  , lima
> +  , makeWrapper
> +}:

formatting is off
