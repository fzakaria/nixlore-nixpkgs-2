From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Bad file descriptor" and "Too many open files"
Date: Sat, 03 Dec 2022 16:43:21 +0000
Message-ID: <101459.c1336195858@nixpkgs.nixlore.dev>
In-Reply-To: <101459@nixpkgs.nixlore.dev>
References: <101459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101459#issuecomment-1336195858
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW: I ran into this again on macOS (thus showing that the workaround I proposed in a comment above was insufficient) but this time found https://github.com/Artturin/nix/commit/2320a2f93e0aa61e8d45dcfb3fb536361a1fcb6f / https://github.com/NixOS/nix/pull/6645 which I think did what was really necessary.

Thanks @Artturin!
