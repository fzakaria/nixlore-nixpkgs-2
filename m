From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea-ultimate: add zlib fhs
Date: Sun, 07 Feb 2021 07:08:06 +0000
Message-ID: <93832.c774618353@nixpkgs.nixlore.dev>
In-Reply-To: <93832@nixpkgs.nixlore.dev>
References: <93832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93832#issuecomment-774618353
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @mkg20001  I tried out this patch and there is one issue - it loads **whole** IntelliJ into chroot and that impacts the terminal as well :/
I believe that LD_LIBRARY_PATH is the only option
