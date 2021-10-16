From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/services/backup/borgbackup.nix: Add retry on fail
Date: Sat, 16 Oct 2021 12:06:07 +0000
Message-ID: <141862.c944905648@nixpkgs.nixlore.dev>
In-Reply-To: <141862@nixpkgs.nixlore.dev>
References: <141862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141862#issuecomment-944905648
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this software always fail for other people too? These options don't do anything, just add discoverability. I would be inclined to suggest just modifying the `systemd` service in your own configuration unless there is evidence to suggest many people a) have this problem, and b) don't know if the `systemd` options.
