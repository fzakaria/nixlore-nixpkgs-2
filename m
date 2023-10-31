From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add filesystem helpers
Date: Tue, 31 Oct 2023 22:15:54 +0000
Message-ID: <258487.c1788111193@nixpkgs.nixlore.dev>
In-Reply-To: <258487@nixpkgs.nixlore.dev>
References: <258487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487#issuecomment-1788111193
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using a user mount on home manager but I'm pretty sure it doesn't matter, nothing special happens here.

Make sure you can mount manually on the command line and then put the arguments in your nix.

I used https://rclone.org/commands/rclone_mount/#rclone-as-unix-mount-helper and the man pages of systemd and mount to figure everything out, it's really well documented.
