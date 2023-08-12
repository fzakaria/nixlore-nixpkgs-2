From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux-firmware: 20230625 -> unstable-2023-07-24"
Date: Sat, 12 Aug 2023 19:54:11 +0000
Message-ID: <247184.c1676076820@nixpkgs.nixlore.dev>
In-Reply-To: <247184@nixpkgs.nixlore.dev>
References: <247184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247184#issuecomment-1676076820
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but I'm not sure where I can report it (there are a bunch of docs for reporting Linux kernel issues, but I can't find any info on where to report linux-firmware issues, and the linux-firmware mailing list seems to basically only have patches). I guess I could use the regressions mailing list?

For the time being I just applied [this](https://github.com/chayleaf/dotfiles/commit/e83ebee39d92ffd3c8e98458688a44b24eae08fe) workaround.

edit: I've sent it to the person who sends amd-ucode updates for now
