From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist-electron: 1.0.8 -> 8.3.3
Date: Fri, 16 Jun 2023 15:00:55 +0000
Message-ID: <237663.c1594837247@nixpkgs.nixlore.dev>
In-Reply-To: <237663@nixpkgs.nixlore.dev>
References: <237663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237663#issuecomment-1594837247
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kylesferrazza I used `sudo nixos-rebuild test -I nixpkgs=<path to your local nixpkgs folder> --fast` against this branch on a logged out Todoist install, I was presented with a link to "click to open a browser to log in" which successfully authenticated me. I also verified that I was running this updated version of todoist by looking at the running process (with `ps` output) to see that it was indeed using the electron 24 I'd specified in this PR. I'm still very new to nix, do you mind checking out this branch and seeing if your problem persists?

Absolutely will do, just away from my machine at the moment and wanted to make sure you tried this.

> --edit I think it's also worth noting that I bumped the AppImage version of Todoist in this PR as well, maybe that fixes the electron compatibility issues you were experiencing?

Yeah, that makes sense, we can use `appimage-run` to run the new appimage and then check the electron version that upstream is using: https://github.com/NixOS/nixpkgs/issues/231111#issuecomment-1555904249
