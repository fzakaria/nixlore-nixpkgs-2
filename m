From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: fix libgit2 dependency
Date: Sat, 06 Nov 2021 16:54:57 +0000
Message-ID: <144851.rc744145718@nixpkgs.nixlore.dev>
In-Reply-To: <144851.patch.dfe107b23cbb@nixpkgs.nixlore.dev>
References: <144851@nixpkgs.nixlore.dev> <144851.patch.dfe107b23cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144851#discussion_r744145718
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
> @@ -20,6 +20,18 @@ let
>          };
>        };
>    };
> +

If this override is likely do be needed by other packages (due to the git2go dependency?) it's better to define another version in `top-level/all-packages.nix`
