From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening an editor window for replying to a message in Evolution mail reboots my machine
Date: Tue, 10 Aug 2021 19:54:43 +0000
Message-ID: <133414.c896275994@nixpkgs.nixlore.dev>
In-Reply-To: <133414@nixpkgs.nixlore.dev>
References: <133414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133414#issuecomment-896275994
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you could use something like `journalctl --since "2021-08-10 20:00:00" --until "2021-08-10 20:03:00"` (I don't use `journald` on my system, so I only remember some random subset of selection options)
