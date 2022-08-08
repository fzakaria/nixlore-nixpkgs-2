From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubocop,psalm,phpstan,phpcs: set meta.mainProgram
Date: Mon, 08 Aug 2022 04:47:32 +0000
Message-ID: <185618.c1207661110@nixpkgs.nixlore.dev>
In-Reply-To: <185618@nixpkgs.nixlore.dev>
References: <185618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185618#issuecomment-1207661110
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like this would be better off being applied to all packages within these languages that use a prefix in the `pname`.

For example, with PHP, `meta.mainProgram` would be set to the original `pname` by default here:
https://github.com/NixOS/nixpkgs/blob/f51f722597598eec959df03ea0ffe82444d6609f/pkgs/top-level/php-packages.nix#L55-L59
