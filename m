From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest-cli: repackage using buildNpmPackage
Date: Sat, 06 May 2023 10:42:02 +0000
Message-ID: <229692.c1537113742@nixpkgs.nixlore.dev>
In-Reply-To: <229692@nixpkgs.nixlore.dev>
References: <229692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229692#issuecomment-1537113742
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also deleted `@nestjs/cli` from `node-packages.nix` so that the alias is not an error in case we want to stay with the current iteration of the alias file
