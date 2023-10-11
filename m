From: "dukeofcool199" <dukeofcool199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `prefetch-npm-deps` and `npmBuildPackage` fail to resolve npm dependencies
Date: Wed, 11 Oct 2023 14:44:23 +0000
Message-ID: <260331.c1757847225@nixpkgs.nixlore.dev>
In-Reply-To: <260331@nixpkgs.nixlore.dev>
References: <260331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260331#issuecomment-1757847225
X-GitHub-Login: dukeofcool199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this.

I just now realized that when I made that repo, I forgot to commit the inclusion of the `npm-prefetch-deps` as a part of the devShell defined in the flake before pushing it up.  I have pushed up those changes just now.

in the repo that i created for this issue, it has a flake with a devShell defined in it that contains the `prefetch-npm-deps` executable.  for this case I am running `nix develop` and then running `prefetch-npm-deps package-lock.json`

as for my environment.
location: my home so this is not a work environment
internet service: starlink
lan: connected to a starlink router over wifi


proxies: none
