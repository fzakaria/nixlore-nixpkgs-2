From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.gnu64.bash` fails to build on `x86_64-linux`
Date: Sat, 04 Nov 2023 06:06:27 +0000
Message-ID: <243164.c1793355465@nixpkgs.nixlore.dev>
In-Reply-To: <243164@nixpkgs.nixlore.dev>
References: <243164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243164#issuecomment-1793355465
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is

- https://github.com/NixOS/nixpkgs/pull/265162

but it causes a mass rebuild and we don't have enough `staging` cycles left before 23.11.
