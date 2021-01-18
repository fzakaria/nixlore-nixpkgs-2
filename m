From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mindustry fails to start
Date: Mon, 18 Jan 2021 17:44:10 +0000
Message-ID: <109798.c762391050@nixpkgs.nixlore.dev>
In-Reply-To: <109798@nixpkgs.nixlore.dev>
References: <109798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109798#issuecomment-762391050
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the error is because you're running nix-shell with --pure. I don't why it would prevent mindustry from running, perhaps it needs access to a file which is forbidden in pure mode. But I got a similar error as you with --pure and it runs fine without it.
