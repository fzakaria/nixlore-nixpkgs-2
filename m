From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conftest inside of a 'nix builld' is coredumping.
Date: Tue, 25 Jan 2022 15:36:42 +0000
Message-ID: <154938.c1021315553@nixpkgs.nixlore.dev>
In-Reply-To: <154938@nixpkgs.nixlore.dev>
References: <154938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154938#issuecomment-1021315553
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general any software segfaulting in the sandbox should probably be investigated separately. I wouldn't be surprised if lots of projects had a conftest-induced segfault during the build process, but I would be surprised if they were identified as coming from git itself.
