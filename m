From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nomad_1_1: 1.1.2 -> 1.1.3, nomad_0_12: drop
Date: Mon, 16 Aug 2021 12:47:57 +0000
Message-ID: <131981.c899481915@nixpkgs.nixlore.dev>
In-Reply-To: <131981@nixpkgs.nixlore.dev>
References: <131981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131981#issuecomment-899481915
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a particular desire to change the build process for `1.0`, as I'd like to maintain the ability to easily backport those version bumps for the remainder of this cycle. I assume/hope that by 21.11 we'll be dropping 1.0 anyway, but if not, I'd rather switch all nomad versions to use `buildGoModule` only at that point.
