From: "damhiya" <damhiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend does not work
Date: Mon, 30 Jan 2023 15:12:02 +0000
Message-ID: <212415.c1408801376@nixpkgs.nixlore.dev>
In-Reply-To: <212415@nixpkgs.nixlore.dev>
References: <212415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212415#issuecomment-1408801376
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After testing, I realized that downgrading pipewire does not solve the problem.
I tried
- reverting https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/f62c40c205f84d70d41fef3f3d361b0e4651a50e.patch
- pipewire 0.3.63
- pipewire 0.3.60

~~But downgrading NixOS revision to https://github.com/NixOS/nixpkgs/commit/9930b3a9c2a364dde4235ed46664d8fffe932b7c gave me a system that suspend works. The version of pipewire in this revision is 0.3.64.~~ (It randomly works and sometimes doesn't)
