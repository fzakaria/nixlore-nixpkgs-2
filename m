From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Fix `-Werror=int-conversion` build error on musl.
Date: Wed, 12 Aug 2020 03:08:19 +0000
Message-ID: <94207.c672542182@nixpkgs.nixlore.dev>
In-Reply-To: <94207@nixpkgs.nixlore.dev>
References: <94207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94207#issuecomment-672542182
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing this on musl practically requires #95234 because otherwise `util-linux` (dependency of `mesa`) does not build.
