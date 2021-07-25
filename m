From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitter: init at unstable-2021-07-18
Date: Sun, 25 Jul 2021 09:27:07 +0000
Message-ID: <131255.rc676115241@nixpkgs.nixlore.dev>
In-Reply-To: <131255.rc675797138@nixpkgs.nixlore.dev>
References: <131255@nixpkgs.nixlore.dev> <131255.rc675797138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131255#discussion_r676115241
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nitter/default.nix b/pkgs/servers/nitter/default.nix
> @@ -0,0 +1,130 @@
> +{ lib

This is hand-crafted (and yes it took a bit of time even with a good editor). I'm definitely motivated to write a nimble2nix script as this would make further update easier, but I need to solve these problems:
- find how to use nimble to resolve and output "locked" versions
- find how to know where is the code in each repository. Sometimes it's at the root, sometimes in `src/` folder.

I believe nimble2nix is out of the scope of this PR. As I use Nitter daily I should keep this file up to date and I will have motivation to write nimble2nix in the long term.
