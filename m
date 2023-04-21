From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Systemd stage 1: Unhide docs and round out assertions about unsupported features.
Date: Fri, 21 Apr 2023 16:47:00 +0000
Message-ID: <226237.c1518090216@nixpkgs.nixlore.dev>
In-Reply-To: <226237@nixpkgs.nixlore.dev>
References: <226237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226237#issuecomment-1518090216
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp I wasn't expecting the networkd PR to be merged first! :P There's a couple of things to change here now.

1. The network module should no longer claim to be incompatible.
2. I should also make the `boot.initrd.systemd.network` options shallow to some extent.
