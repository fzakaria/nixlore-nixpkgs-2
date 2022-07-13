From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg-config: fixes for prefixed pkg-config
Date: Wed, 13 Jul 2022 17:09:35 +0000
Message-ID: <176952.c1183475340@nixpkgs.nixlore.dev>
In-Reply-To: <176952@nixpkgs.nixlore.dev>
References: <176952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176952#issuecomment-1183475340
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the pkg-config prefixing and left the patches required to get that to work properly, since they're still needed for proper cross-compilation. Dropped some things that were already fixed in other PRs (mainly neon, I think).
