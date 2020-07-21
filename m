From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: Request credentials only for selected pools
Date: Tue, 21 Jul 2020 06:27:10 +0000
Message-ID: <93395.c661661487@nixpkgs.nixlore.dev>
In-Reply-To: <93395@nixpkgs.nixlore.dev>
References: <93395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93395#issuecomment-661661487
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All those should not exercise encryption though:

@GrahamcOfBorg test zfs.stable zfs.unstable zfs.installer
