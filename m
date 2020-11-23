From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:40:20 +0000
Message-ID: <104662.c732137587@nixpkgs.nixlore.dev>
In-Reply-To: <104662@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#issuecomment-732137587
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certainly - most of my suggestions are simply to fix up stuff missed in the initial commit - the only one that is an actual issue is `pkgs/applications/audio/nootka/default.nix` -> Looks like one reference to `${name}` wasn't changed to `${pname}`, so that would break the build

The rest are just adding on to the legwork you already did in updating most scenarios :)
