From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/plasma5: 5.23.5 -> 5.24.0
Date: Tue, 15 Feb 2022 12:49:43 +0000
Message-ID: <158716.c1040234287@nixpkgs.nixlore.dev>
In-Reply-To: <158716@nixpkgs.nixlore.dev>
References: <158716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158716#issuecomment-1040234287
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd just drop the patch now. The bug is already present in the version currently on release channels so nothing will change even if this is merged before the kf5.91 PR, and once that is merged things will work. If this is merged with the patch it'll break once kf5.91 is merged and require another change to that PR or a new PR to drop the patch, delaying things again.
