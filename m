From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] CLOSED shavee: init at 0.5.1
Date: Sat, 25 Mar 2023 02:10:42 +0000
Message-ID: <220515.c1483681576@nixpkgs.nixlore.dev>
In-Reply-To: <220515@nixpkgs.nixlore.dev>
References: <220515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220515#issuecomment-1483681576
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 220515` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- shavee

It also builds on my pinebook without zfs modules, so I'm not sure what exactly causes the problems in qemu-aarch64. Since hydra uses native aarch64 builders, leaving the check in should be fine.
