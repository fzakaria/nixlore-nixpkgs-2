From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: fix libgit2 dependency
Date: Sat, 06 Nov 2021 18:37:51 +0000
Message-ID: <144851.rc744155352@nixpkgs.nixlore.dev>
In-Reply-To: <144851.rc744145718@nixpkgs.nixlore.dev>
References: <144851@nixpkgs.nixlore.dev> <144851.rc744145718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144851#discussion_r744155352
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
> @@ -20,6 +20,18 @@ let
>          };
>        };
>    };
> +

I agree, we should expose it
