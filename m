From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux-firmware: 20230625 -> unstable-2023-07-24"
Date: Thu, 24 Aug 2023 08:27:02 +0000
Message-ID: <247184.c1691238846@nixpkgs.nixlore.dev>
In-Reply-To: <247184@nixpkgs.nixlore.dev>
References: <247184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247184#issuecomment-1691238846
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok it's not as simple as I thought, my workaround doesn't even work... heisenbugs in this area are just the worst

Edit: f2eb058afc57348cde66852272d6bf11da1eef8f is another commit that has to be reverted, so both fam17h and fam19h microcode updates break it
