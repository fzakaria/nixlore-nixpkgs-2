From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deepdiff: fix by adding mmh3 dependency
Date: Sat, 29 Aug 2020 18:56:07 +0000
Message-ID: <96551.r478148440@nixpkgs.nixlore.dev>
In-Reply-To: <96551@nixpkgs.nixlore.dev>
References: <96551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96551#pullrequestreview-478148440
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
3 packages failed to build:
appdaemon python37Packages.pyatv python38Packages.pyatv

6 packages built:
python27Packages.mmh3 python37Packages.deepdiff python37Packages.mmh3 python38Packages.deepdiff python38Packages.mmh3 sublime-music
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
