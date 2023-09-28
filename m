From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atlauncher: 3.4.30.0 -> 3.4.34.0
Date: Thu, 28 Sep 2023 04:23:19 +0000
Message-ID: <257299.c1738411593@nixpkgs.nixlore.dev>
In-Reply-To: <257299@nixpkgs.nixlore.dev>
References: <257299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257299#issuecomment-1738411593
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, @pbsds, thanks for the review!

One more thing, this PR adds a breaking change (moving the working directory from `~/.atlauncher` to `~/.local/share/ATLauncher`). This would mean anyone using this package would need to move their existing data to the newer directory.

Is there a process to mark this through `nixpkgs` or?

Reading [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), I think no additional things need to be done as this package hasn't yet been released in any release cycle and only persists within `nixos-unstable`. Do correct me if I'm wrong, though.
