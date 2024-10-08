From: "ahmedelgabri" <ahmedelgabri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn sets $NODE env variable to the node version from nix which breaks some usages
Date: Tue, 08 Oct 2024 15:20:14 +0000
Message-ID: <145634.c2400149663@nixpkgs.nixlore.dev>
In-Reply-To: <145634@nixpkgs.nixlore.dev>
References: <145634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145634#issuecomment-2400149663
X-GitHub-Login: ahmedelgabri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I will close the issue because, at the time I opened this, I was new to Nix and was a bit more used to things installed globally with Homebrew and stuff… 

3 years later I don't think this is a bug, because things like nix shell or flakes devShells are better to manage project dependencies locally and not in a global way. and this is how I work now, I don't install anything globally. 

Any project I'm working on either has `shell.nix` or `flake.nix` which is automatically loaded with `direnv` and will use `yarn` with the same node version I use with nix like what @j-a-m-l or @thall suggested above.
