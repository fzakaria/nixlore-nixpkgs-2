From: "dukeofcool199" <dukeofcool199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `prefetch-npm-deps` and `npmBuildPackage` fail to resolve npm dependencies
Date: Wed, 11 Oct 2023 21:51:56 +0000
Message-ID: <260331.c1758599339@nixpkgs.nixlore.dev>
In-Reply-To: <260331@nixpkgs.nixlore.dev>
References: <260331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260331#issuecomment-1758599339
X-GitHub-Login: dukeofcool199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the flake input to the following

`inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";`

and both `prefetch-npm-deps`  and `buildNpmPackage` function as expected

sorry this ended up being a versioning/fat fingering issue.  I greatly appreciate your help and your patience.

I will close this issue now.
