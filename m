From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: FreeTube
Date: Mon, 11 Jan 2021 18:34:54 +0000
Message-ID: <109014.c758141917@nixpkgs.nixlore.dev>
In-Reply-To: <109014@nixpkgs.nixlore.dev>
References: <109014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109014#issuecomment-758141917
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/109036
Looks like a package is on the way. Current version needs some work before it's merged but you can try it out with:
`nix-env -f https://github.com/ryneeverett/nixpkgs/archive/freetube-init.tar.gz -iA freetube`
(installs to nix-env)
