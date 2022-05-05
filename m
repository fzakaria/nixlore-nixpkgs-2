From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] coreutils: 9.0 -> 9.1
Date: Thu, 05 May 2022 02:07:10 +0000
Message-ID: <169046.r962803947@nixpkgs.nixlore.dev>
In-Reply-To: <169046@nixpkgs.nixlore.dev>
References: <169046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169046#pullrequestreview-962803947
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I applied this to an x86_64 NixOS master and rebuilt and booted into the system and did not encounter issues. I tested `cp -a` and `cp -a --reflink=never` on btrfs and did not see issues. I looked through https://lists.gnu.org/archive/html/bug-coreutils/ and did not see any 9.1-specific reports.

Reviewed-by: ivan <ivan@users.noreply.github.com>
