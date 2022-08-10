From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Wed, 10 Aug 2022 14:51:32 +0000
Message-ID: <179822.c1210787503@nixpkgs.nixlore.dev>
In-Reply-To: <179822@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#issuecomment-1210787503
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is blocking #182618, I cleaned up it a bit, addressed the remaining review comments and reverted some pointless changes (e.g. exporting `configureScript`): https://github.com/NixOS/nixpkgs/pull/185928
