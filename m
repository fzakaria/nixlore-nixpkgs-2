From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Systemd stage 1: Unhide docs and round out assertions about unsupported features.
Date: Sat, 22 Apr 2023 14:23:53 +0000
Message-ID: <226237.c1518671511@nixpkgs.nixlore.dev>
In-Reply-To: <226237@nixpkgs.nixlore.dev>
References: <226237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226237#issuecomment-1518671511
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I thought I had checked the `boot.initrd.*Commands` things better than I did. We should probably revert that specific change and go over it with a more fine tooth comb, preferably but not necessarily before 23.05.
