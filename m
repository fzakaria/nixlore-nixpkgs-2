From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 13.6.0 -> 13.6.1
Date: Tue, 24 Nov 2020 06:19:45 +0000
Message-ID: <104689.rc529227490@nixpkgs.nixlore.dev>
In-Reply-To: <104689.patch.72ba4fce76f4@nixpkgs.nixlore.dev>
References: <104689@nixpkgs.nixlore.dev> <104689.patch.72ba4fce76f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104689#discussion_r529227490
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
> @@ -19,14 +19,14 @@ let
>        };
>    };
>  in buildGoPackage rec {

I noticed they have a go.mod now. can we ditch the 300+ line deps.nix's ? https://gitlab.com/gitlab-org/gitaly/-/blob/master/go.mod
