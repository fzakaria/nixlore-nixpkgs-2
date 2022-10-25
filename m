From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: 0.35.1 -> 0.36.0
Date: Tue, 25 Oct 2022 11:32:22 +0000
Message-ID: <197699.c1290404619@nixpkgs.nixlore.dev>
In-Reply-To: <197699@nixpkgs.nixlore.dev>
References: <197699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197699#issuecomment-1290404619
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build script isn't running because of the Node bump -- once you `npm run build`, `lib` will be created.

~~I think you just need to pass `--development` or similar to node2nix to get it to install the required dependencies?~~ It's already done, oops.
