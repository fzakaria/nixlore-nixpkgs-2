From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [regression] Using `prev.*Platform` in overlays causes infinite recursion in `nixpkgs-unstable`
Date: Wed, 26 Apr 2023 16:15:42 +0000
Message-ID: <228173.c1523692983@nixpkgs.nixlore.dev>
In-Reply-To: <228173@nixpkgs.nixlore.dev>
References: <228173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228173#issuecomment-1523692983
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The top-level {build,host,target}Platform were deprecated in https://github.com/NixOS/nixpkgs/pull/209816 so they were moved to aliases, looks like there's a issue with aliases and some top conditionals.

Your use case is rare enough that a mention in release-notes should be enough https://github.com/NixOS/nixpkgs/pull/228343
