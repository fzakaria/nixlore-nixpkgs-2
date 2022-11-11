From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Fri, 11 Nov 2022 15:53:26 +0000
Message-ID: <197185.rc1020344509@nixpkgs.nixlore.dev>
In-Reply-To: <197185.patch.1948179a74e8@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev> <197185.patch.1948179a74e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#discussion_r1020344509
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/.prettierignore b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/.prettierignore
> @@ -0,0 +1 @@
> +node_modules

According to https://prettier.io/docs/en/ignore.html prettier should ignore `node_modules` by default?
