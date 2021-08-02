From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djv: init at 2.0.8-unstable-2021-07-31
Date: Mon, 02 Aug 2021 08:08:05 +0000
Message-ID: <132309.rc680757137@nixpkgs.nixlore.dev>
In-Reply-To: <132309.rc680680580@nixpkgs.nixlore.dev>
References: <132309@nixpkgs.nixlore.dev> <132309.rc680680580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132309#discussion_r680757137
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/djv/default.nix b/pkgs/applications/graphics/djv/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +let
> +
> +  # The way third-party dependencies are packaged has changed
> +  # significantly from the 2.0.8 release. This means any packaging
> +  # effort for the 2.0.8 release would have to be redone for the next
> +  # release. Hence we package the git version for now and can easily
> +  # jump onto the next release once it's available.
> +  djvVersion = "2.0.8-git20210731";

Applied.
