From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxc-container: create `/sbin` to link init
Date: Fri, 15 Dec 2023 14:00:49 +0000
Message-ID: <152818.c1857930694@nixpkgs.nixlore.dev>
In-Reply-To: <152818@nixpkgs.nixlore.dev>
References: <152818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152818#issuecomment-1857930694
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would need to be rebased and updated, but I don't understand why this mkdir is necessary. `/sbin` should be created in the base image already https://github.com/NixOS/nixpkgs/blob/d4af6e420f92351da65e6726fe7246adc9e1d498/nixos/modules/virtualisation/lxc-container.nix#L43-L46

I'd be happy to troubleshoot more deeply if one can provide me steps to reproduce the issue. Otherwise I'm re-closing this.
