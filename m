From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 13.6.0 -> 13.6.1
Date: Tue, 24 Nov 2020 21:12:34 +0000
Message-ID: <104689.rc529880819@nixpkgs.nixlore.dev>
In-Reply-To: <104689.rc529227490@nixpkgs.nixlore.dev>
References: <104689@nixpkgs.nixlore.dev> <104689.rc529227490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104689#discussion_r529880819
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
> @@ -19,14 +19,14 @@ let
>        };
>    };
>  in buildGoPackage rec {

I think people have different opinions on which Go tooling should be used. I personally don't care so I changed it to buildGoModule and removed the deps.nix.
