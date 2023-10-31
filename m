From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add filesystem helpers
Date: Tue, 31 Oct 2023 21:57:32 +0000
Message-ID: <258487.c1788093714@nixpkgs.nixlore.dev>
In-Reply-To: <258487@nixpkgs.nixlore.dev>
References: <258487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487#issuecomment-1788093714
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically `fuse.rclonefs` means that it'll use the `mount.fuse` mount helper which will then look for an `rclonefs` binary to connect to. This setting work for non root mounts.

Using `rclone` will look for a `mount.rclone` binary in the path and will need root privileges to run it.
