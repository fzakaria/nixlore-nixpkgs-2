From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.installer crashes with "Killed"
Date: Mon, 26 Oct 2020 04:43:06 +0000
Message-ID: <101732.c716299571@nixpkgs.nixlore.dev>
In-Reply-To: <101732@nixpkgs.nixlore.dev>
References: <101732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101732#issuecomment-716299571
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, those installer tests with QEMU EAT RAM. I think this took down hydra in 20.03 but with some quick thinking we found a way to make that continue to work. But yeah, I think for sure all those installer tests could not run on 16GIB, the oom killer for sure saved u.
