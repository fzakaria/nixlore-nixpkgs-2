From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm: remove derivation
Date: Fri, 20 Sep 2024 13:22:56 +0000
Message-ID: <141812.c2363729191@nixpkgs.nixlore.dev>
In-Reply-To: <141812@nixpkgs.nixlore.dev>
References: <141812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141812#issuecomment-2363729191
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know this was opened 3 years ago, but i can't seem to find a way to download `graalvm8-ce`, as trying to build my config with it installed just says it doesn't exist, and 11+ versions give an error telling me to use `graalvm-ce` instead, which uses version 22 as of right now

Both `graalvm8-ce` and `graalvm11-ce` were deprecated a long time ago by upstream, so this is why they're removed.
