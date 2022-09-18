From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
Date: Sun, 18 Sep 2022 02:04:48 +0000
Message-ID: <191724.r1111483439@nixpkgs.nixlore.dev>
In-Reply-To: <191724@nixpkgs.nixlore.dev>
References: <191724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191724#pullrequestreview-1111483439
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

No opinion on the changes (sorry, not my area of expertise), but the commit message should be made a bit more clear (we have a lot of setup hooks):
```diff
- setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
+ cc-wrapper: don't add duplicate flags to NIX_CFLAGS_COMPILE
```

(I reworded it a bit, feel free to play around with it, though.)
