From: "chasevasic" <chasevasic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby: documentation is missing
Date: Mon, 09 Oct 2023 06:38:40 +0000
Message-ID: <154283.c1752421029@nixpkgs.nixlore.dev>
In-Reply-To: <154283@nixpkgs.nixlore.dev>
References: <154283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154283#issuecomment-1752421029
X-GitHub-Login: chasevasic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, any reason why this has not been fixed? If I have enabled development docs in my system flake, I should not need to enter a nix shell for system-wide applications to access them without modifying environment vars or using my own shims. For example, using neovim with a ruby LSP, I cannot see yard docs even though they are in my system closure, unless I modify environment variables or run it inside a nix shell.
