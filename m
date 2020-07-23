From: "Church-" <Church-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Thu, 23 Jul 2020 17:32:07 +0000
Message-ID: <93654.c663136252@nixpkgs.nixlore.dev>
In-Reply-To: <93654@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#issuecomment-663136252
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to suggest adding a blurb in the release notes that you should make a backup, etc, etc.
I'm wondering if the service can't be patched to make a backup on next run.
`cp -r /var/lib/jellyfin /var/lib/jellyfin.backup` or something. Stick it with a conditional in a preExec step in the service.
