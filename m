From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feat(npm): buildNpmPackage to aling with NPM specification and implementations for copying files
Date: Wed, 24 May 2023 11:07:21 +0000
Message-ID: <219673.c1560918357@nixpkgs.nixlore.dev>
In-Reply-To: <219673@nixpkgs.nixlore.dev>
References: <219673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219673#issuecomment-1560918357
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw, you could update the `package.json` file to fix that or you could just use a custom `installPhase` to work around it (just don't forget to prune)
