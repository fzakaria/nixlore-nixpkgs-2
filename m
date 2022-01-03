From: "garrett-hopper" <garrett-hopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.5.4 -> 0.5.7
Date: Mon, 03 Jan 2022 20:41:16 +0000
Message-ID: <152790.c1004346091@nixpkgs.nixlore.dev>
In-Reply-To: <152790@nixpkgs.nixlore.dev>
References: <152790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152790#issuecomment-1004346091
X-GitHub-Login: garrett-hopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, it might be worth fixing logseq's usage of an NPM provided `git`.

Error:
```
commit error: error: git could not be found at the expected path: '/nix/store/gwhd5ccjwmbfsyriamxrrznanw7hp4lm-logseq-0.5.4/share/logseq/resources/app/node_modules/dugite/git/bin/git'. this might be a problem with how the application is packaged, so confirm this folder hasn't been removed when packaging.
```
