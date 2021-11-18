From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename fetchPypi -> fetchFromPyPI
Date: Thu, 18 Nov 2021 00:45:52 +0000
Message-ID: <119896.c972380024@nixpkgs.nixlore.dev>
In-Reply-To: <119896@nixpkgs.nixlore.dev>
References: <119896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119896#issuecomment-972380024
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am thinking in something like this:

- Change the definition of `fetchPypi` to `fetchFromPyPI`
- Create the alias - outside `aliases.nix`, because it is filtered out when enableAliases is disabled
- Modify docs reflecting the new function
- pull-request

After this PR be merged, the sprint can begin!

The sprint can be made in small steps, after all ripgrep returns 6400+ hits

After the sprint, move the alias to `aliases.nix`
