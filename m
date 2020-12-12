From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: License of package versus license of source/project and propagation of licenses
Date: Sat, 12 Dec 2020 08:36:10 +0000
Message-ID: <106471.c743724385@nixpkgs.nixlore.dev>
In-Reply-To: <106471@nixpkgs.nixlore.dev>
References: <106471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106471#issuecomment-743724385
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're going in that direction: I think it would also be good to have some sort of tagging not only in the expressions that define a package, but to propagate this info to the outputs instead. I'm not sure if we need modifications to nix for that or if putting a file in $out/nix-support would be sufficient for this…
