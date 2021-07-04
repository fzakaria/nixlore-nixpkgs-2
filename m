From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kile-wl: 2021-06-01 -> 2021-06-24
Date: Sun, 04 Jul 2021 18:43:22 +0000
Message-ID: <128857.rc663541942@nixpkgs.nixlore.dev>
In-Reply-To: <128857.patch.1e9314766240@nixpkgs.nixlore.dev>
References: <128857@nixpkgs.nixlore.dev> <128857.patch.1e9314766240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128857#discussion_r663541942
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kile-wl/default.nix b/pkgs/applications/misc/kile-wl/default.nix
> @@ -2,20 +2,20 @@
> [...]
>    };
>  
>    passthru.updateScript = unstableGitUpdater {
>      url = "https://gitlab.com/snakedye/kile.git";
>    };
>  
> -  cargoSha256 = "sha256-dzOkiZYHQu5AuwkbWEtIJAyZ1TNIGYkfz+S3q6K384w=";
> +  cargoLock.lockFile = ./Cargo.lock;

this is not needed as upstream now commits the lockfile.
