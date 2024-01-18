From: "turlando" <turlando@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange nondeterministic boot failure when `boot.initrd.systemd.enable=true`
Date: Thu, 18 Jan 2024 22:07:49 +0000
Message-ID: <245089.c1899298907@nixpkgs.nixlore.dev>
In-Reply-To: <245089@nixpkgs.nixlore.dev>
References: <245089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245089#issuecomment-1899298907
X-GitHub-Login: turlando
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @ElvishJerricco. `after = ["zfs-import.target"]` in `ephemeral-root.service` was not enough. I'm wondering if `wantedBy = ["initrd.target"]` is redundant at this point. Thanks again and sorry for the false alarm.
