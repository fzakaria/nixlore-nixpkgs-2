From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A list of packages that grep for "python2"
Date: Fri, 14 Jan 2022 16:40:36 +0000
Message-ID: <148779.c1013281820@nixpkgs.nixlore.dev>
In-Reply-To: <148779@nixpkgs.nixlore.dev>
References: <148779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-1013281820
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, it uses node2nix by @svanderburg which seems to spit out code that requires python2.

node2nix uses `if nodejs ? python then nodejs.python else python2`. I think this could just be changed to `nodejs.python`, I doubt anyone is still relying on node2nix working with Nixpkgs 20.03.
