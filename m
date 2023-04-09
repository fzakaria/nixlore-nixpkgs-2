From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestions for improvements to the network-interfaces.nix implementation of networking
Date: Sun, 09 Apr 2023 20:14:37 +0000
Message-ID: <225353.c1501204899@nixpkgs.nixlore.dev>
In-Reply-To: <225353@nixpkgs.nixlore.dev>
References: <225353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225353#issuecomment-1501204899
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so, I made a mistake on my end (typo). Turns out that broadcast address 0.0.0.0 works after all, but, I do stick to the idea that we need to set it validly, i.e. with `brd +`.
