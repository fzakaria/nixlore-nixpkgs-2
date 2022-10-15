From: "JCapucho" <JCapucho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.bismuth: 3.1.3 -> 3.1.4
Date: Sat, 15 Oct 2022 14:15:32 +0000
Message-ID: <195946.c1279754504@nixpkgs.nixlore.dev>
In-Reply-To: <195946@nixpkgs.nixlore.dev>
References: <195946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195946#issuecomment-1279754504
X-GitHub-Login: JCapucho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with plasma `5.26` if fixes the bug where windows would be tiled out of screen making them inaccessible, had to follow the steps in https://github.com/NixOS/nixpkgs/issues/171318 to make the new version work, so running:
```
rm -rf ~/.cache/{k*,plasma*}
```
And logging out and back in.
