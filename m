From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Fri, 11 Nov 2022 23:48:43 +0000
Message-ID: <197185.rc1020615359@nixpkgs.nixlore.dev>
In-Reply-To: <197185.rc1020344509@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev> <197185.rc1020344509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#discussion_r1020615359
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/.prettierignore b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/.prettierignore
> @@ -0,0 +1 @@
> +node_modules

It's supposed to, but in practice it was running on node_modules without the `.prettierignore`. Perhaps the prettier version is pinned before https://github.com/prettier/prettier/pull/2185 went in, or perhaps it's something in my environment, but it seemed like a safe change.
