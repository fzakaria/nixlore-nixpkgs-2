From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.6.2 -> 1.8.0
Date: Sat, 04 Mar 2023 08:44:33 +0000
Message-ID: <219450.c1454666697@nixpkgs.nixlore.dev>
In-Reply-To: <219450@nixpkgs.nixlore.dev>
References: <219450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219450#issuecomment-1454666697
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, the only way to handle this case for node2nix is to use lock file([Using NPM lock files](https://github.com/svanderburg/node2nix#using-npm-lock-files)). But I don't think it's a good way.
I think we should leave it as-is right now if we don't have any other choices .
