From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: fix builds on x86_64-darwin
Date: Thu, 29 Sep 2022 17:46:43 +0000
Message-ID: <193533.c1262608445@nixpkgs.nixlore.dev>
In-Reply-To: <193533@nixpkgs.nixlore.dev>
References: <193533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193533#issuecomment-1262608445
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, we have a [patch for Node 14](https://github.com/NixOS/nixpkgs/blob/5cac465ec618cdc6e9077b447b4a5b138e482ddb/pkgs/development/web/nodejs/bypass-xcodebuild.diff) to disable the use of xcbuild (no clue why it wasn't applied to any future versions).

As part of my work on buildNpmPackage, I was going to port it to newer versions, which would (hopefully) mean that it's not required for these packages. If you'd like to do it instead, let me know -- no need to duplicate work :)
