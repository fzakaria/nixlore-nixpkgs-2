From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add /var/lib/nixos to pathsNeededForBoot
Date: Mon, 27 Sep 2021 04:49:09 +0000
Message-ID: <112823.c927527679@nixpkgs.nixlore.dev>
In-Reply-To: <112823@nixpkgs.nixlore.dev>
References: <112823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112823#issuecomment-927527679
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a trivial change that would avoid subtle breakage for users with heavily partitioned systems, will change nothing for users who don't, and is unlikely to introduce any regressions. It will additionally make the list of mountpoints we depend on during boot more explicit. Is there a good reason to not just accept it as-is, given the lack of foreseeable downsides?
