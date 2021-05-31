From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Mon, 31 May 2021 22:47:14 +0000
Message-ID: <123401.rc642696888@nixpkgs.nixlore.dev>
In-Reply-To: <123401.rc641771752@nixpkgs.nixlore.dev>
References: <123401@nixpkgs.nixlore.dev> <123401.rc641771752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123401#discussion_r642696888
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -0,0 +1,525 @@
> +{ pkgs

meh, I guess I don't feel strongly about it, and it seems that the current paradigm is to use `top-level`. I'll resolve this.
