From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pe-parse: drop `no-sign-conversion` compile flag
Date: Mon, 16 May 2022 07:04:52 +0000
Message-ID: <173037.c1127301522@nixpkgs.nixlore.dev>
In-Reply-To: <173037@nixpkgs.nixlore.dev>
References: <173037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173037#issuecomment-1127301522
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer if we disable Werror for all packages to prevent (needless!) breakages on compiler upgrades.
