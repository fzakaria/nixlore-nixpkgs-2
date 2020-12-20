From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] qutebrowser: 1.13.1 -> 1.14.1
Date: Sun, 20 Dec 2020 01:46:04 +0000
Message-ID: <107232.c748550842@nixpkgs.nixlore.dev>
In-Reply-To: <107232@nixpkgs.nixlore.dev>
References: <107232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107232#issuecomment-748550842
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there's a good reason to update, I'm not against it. But without a good reason it's much more important to get qt5.qtwebengine 5.12.2. If any one of the maintainers has a different opinion then forget what I said.
If you want the latest features of the software you use, changing your whole system to nixos-unstable is a good idea in general. I use it every day and there are rarely issues related to running nixos-unstable (the naming is actually quite misleading, commits going into the master branch are reviewed as much as commits going into the release branches). You can imagine it a bit like the ArchLinux rolling release model, but thanks to Nix, we have easy rollbacks.
