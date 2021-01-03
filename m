From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geth: initial service
Date: Sun, 03 Jan 2021 23:07:55 +0000
Message-ID: <106983.c753689633@nixpkgs.nixlore.dev>
In-Reply-To: <106983@nixpkgs.nixlore.dev>
References: <106983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106983#issuecomment-753689633
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@excogitation I ussually attacht to the node over http via `geth attach http://localhost:8545`. Adding an option would sure be possible. Do you see an advantage in having IPC too? The option could also be added later should the need arise.

As the module supports multiple instances, it might also be worth to create a wrapper script `geht-<instance>`, that has the correct parameters already set.
