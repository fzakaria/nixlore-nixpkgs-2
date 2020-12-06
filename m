From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git subcommands display uncolored output in all terminals under xfce
Date: Sun, 06 Dec 2020 22:22:03 +0000
Message-ID: <89315.c739574530@nixpkgs.nixlore.dev>
In-Reply-To: <89315@nixpkgs.nixlore.dev>
References: <89315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89315#issuecomment-739574530
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cxandru Hey, I think I found a cure.

I had a version of busybox installed in my nix profile as `root` user. I removed it from the root profile and since then I can access man pages again, do have colored `git` output and the weird behavior of the `nixos-container` command stopped.
