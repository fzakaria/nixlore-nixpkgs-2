From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shouldn't environment.homeBinInPath put ~/bin at the end of $PATH instead?
Date: Tue, 25 Aug 2020 01:52:59 +0000
Message-ID: <93723.c679455418@nixpkgs.nixlore.dev>
In-Reply-To: <93723@nixpkgs.nixlore.dev>
References: <93723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93723#issuecomment-679455418
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And also, if some program can write to `~/.bin`, it can also just read `~/.ssh` directly, no need to mess with overriding binaries. As soon as you run malicious code with full user permissions, it's game over, unless you protect against that with apparmor or so.
