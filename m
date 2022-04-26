From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vapoursynth: fix nix search version parsing
Date: Tue, 26 Apr 2022 17:47:51 +0000
Message-ID: <170414.c1110081953@nixpkgs.nixlore.dev>
In-Reply-To: <170414@nixpkgs.nixlore.dev>
References: <170414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170414#issuecomment-1110081953
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you! This explains why vapoursynth

All packages that result in symlinkJoin, buildFHSUserEnv, runCommand aren't listed because it doesn't have pname+version.
There is currently 510 packages not listing: https://gist.github.com/superherointj/ad36485b996c8ecd7259ddbc6af28ec1
