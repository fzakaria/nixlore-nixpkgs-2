From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Sat, 29 May 2021 08:46:34 +0000
Message-ID: <123401.rc641911344@nixpkgs.nixlore.dev>
In-Reply-To: <123401.rc641771752@nixpkgs.nixlore.dev>
References: <123401@nixpkgs.nixlore.dev> <123401.rc641771752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123401#discussion_r641911344
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -0,0 +1,525 @@
> +{ pkgs

I think `top-level` is a good place for package sets.
