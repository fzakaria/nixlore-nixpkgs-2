From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch: init at 25.5.1
Date: Sat, 16 Jul 2022 19:03:34 +0000
Message-ID: <157921.c1186267538@nixpkgs.nixlore.dev>
In-Reply-To: <157921@nixpkgs.nixlore.dev>
References: <157921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157921#issuecomment-1186267538
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had similar issues (dll import errors) with another game running with wine (v rising server), removing `.cache .config .local .steam .wine` in the game directory and then starting it again resolved my issues, I will try to narrow it down (probably `.wine` is enough), I did not find a bug report about that hence my comment here, the link to the bug report on the dale.itch.io website seems broken as well. I assume this is a wine issue but did not find much at all..
