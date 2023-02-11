From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: Fail on boot due to `zfs` mount point being non-empty
Date: Sat, 11 Feb 2023 08:54:38 +0000
Message-ID: <212762.c1426665315@nixpkgs.nixlore.dev>
In-Reply-To: <212762@nixpkgs.nixlore.dev>
References: <212762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212762#issuecomment-1426665315
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the clarification (and patience to explain these things! :D) as I had misunderstood some parts! 

But if I do not add `/home` as a `fileSystems` option, there would be no reference to it in the `NixOS` configuration, correct?
