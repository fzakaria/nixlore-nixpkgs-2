From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/manual-config: prevent chmod errors when there is no arch specific Makefile
Date: Thu, 24 Dec 2020 07:25:05 +0000
Message-ID: <107473.c750786238@nixpkgs.nixlore.dev>
In-Reply-To: <107473@nixpkgs.nixlore.dev>
References: <107473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107473#issuecomment-750786238
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, IMO an improvement with no direct benefit for the user that causes a significant amount of rebuilds should go to staging.

This way it's bundled with all the other rebuilds that would have to happen anyways.
