From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: with stdenv.lib; in meta -> with lib;
Date: Mon, 11 Jan 2021 18:35:00 +0000
Message-ID: <108978.c758141987@nixpkgs.nixlore.dev>
In-Reply-To: <108978@nixpkgs.nixlore.dev>
References: <108978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108978#issuecomment-758141987
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval in `pkgs/os-specific/linux/nvidia-x11/persistenced.nix` blocking hydra on staging-next. Please test treewide changes with `hydra-eval-jobs`.
