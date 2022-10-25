From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: 0.35.1 -> 0.36.0
Date: Tue, 25 Oct 2022 12:28:42 +0000
Message-ID: <197699.c1290465673@nixpkgs.nixlore.dev>
In-Reply-To: <197699@nixpkgs.nixlore.dev>
References: <197699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197699#issuecomment-1290465673
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > because of the Node bump
> 
> Uh what now? Why isn't node2nix taking care of that for me 🤔

It used to, but doesn't now because [`--ignore-scripts` is passed to `npm install`](https://github.com/NixOS/nixpkgs/blob/08d867335f4f3be86688b3cabce2d23413e54e47/pkgs/development/node-packages/node-env.nix#L470), which runs the `prepare` script.

As to why this change was made, not sure. @lilyinstarlight would know :)
