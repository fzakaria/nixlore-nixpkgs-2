From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs is a mess
Date: Mon, 15 Feb 2021 01:37:37 +0000
Message-ID: <107539.c778886930@nixpkgs.nixlore.dev>
In-Reply-To: <107539@nixpkgs.nixlore.dev>
References: <107539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107539#issuecomment-778886930
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Package subsets (i.e. pythonPackages, haskellPackages)

Most of these are generated package sets pulled from some external repository. They should all be migrated to separate repositories, perhaps in `nix-community`, and flake-ified. CI can then automate updates without requiring manual review.

Obviously this would need to wait until flakes are in Nix stable.
