From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Thu, 19 Oct 2023 05:52:16 +0000
Message-ID: <253203.c1770103469@nixpkgs.nixlore.dev>
In-Reply-To: <253203@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#issuecomment-1770103469
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked and pushed up the changes. I'm unfortunately still having a hell of a time reproducing the `Invalid URI` exception, even after running on a fresh install of NixOS on a separate machine.

I have a [branch](https://github.com/peeley/AM2RLauncher/tree/nixify) of AM2RLauncher that contains a `flake.nix` for running and testing local changes to the launcher. I'll try to introduce breaking changes to find the root cause of the exception.
