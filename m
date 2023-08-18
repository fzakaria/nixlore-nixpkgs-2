From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carto: use buildNpmPackage
Date: Fri, 18 Aug 2023 07:28:20 +0000
Message-ID: <249879.r1584007879@nixpkgs.nixlore.dev>
In-Reply-To: <249879@nixpkgs.nixlore.dev>
References: <249879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249879#pullrequestreview-1584007879
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested:
- Builds fine on x86_64-linux
- `--version` works
- Diff with previous version:
  - ~~The output from this PR has a `bin/carto`, which is a good improvement.~~ EDIT: that's my `find` invocation not following symlinks, ignore :)
  - However the man page isn't properly copied to `share/man/carto.1` anymore. That's likely a `buildNpmPackage` bug/missing feature? I don't really see that as a major issue though.

Reviewed-by: delroth <delroth@users.noreply.github.com>
