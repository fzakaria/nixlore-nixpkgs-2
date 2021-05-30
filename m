From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixFlakes fails to build on aarch64-darwin
Date: Sun, 30 May 2021 15:23:17 +0000
Message-ID: <124814.c851016672@nixpkgs.nixlore.dev>
In-Reply-To: <124814@nixpkgs.nixlore.dev>
References: <124814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124814#issuecomment-851016672
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixFlakes = nixUnstable;
https://github.com/NixOS/nixpkgs/blob/d3bc4f9f9a03e9134a35c8274ea9faefc1de93c3/pkgs/top-level/aliases.nix#L498

Maybe this ticket has a better home in https://github.com/NixOS/nix ?

the nixUnstable also seems to be targeting few months old revision (20th march 2021?)
https://github.com/NixOS/nixpkgs/blob/7a2a68316ee29534f3e6c139f21370a3ce21e675/pkgs/tools/package-management/nix/default.nix#L208-L211
