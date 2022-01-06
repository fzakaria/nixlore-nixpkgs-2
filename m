From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Omit `--adapter` from invocations if `null` supplied
Date: Thu, 06 Jan 2022 16:37:26 +0000
Message-ID: <153147.c1006733242@nixpkgs.nixlore.dev>
In-Reply-To: <153147@nixpkgs.nixlore.dev>
References: <153147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153147#issuecomment-1006733242
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading the [documentation](https://caddyserver.com/docs/config-adapters), reviewing the conversation in this thread, and trying to recall what happened with my initial tests I believe this is what we're all looking for: https://github.com/NixOS/nixpkgs/commit/7556fd748a0ecfa311710aa2a0f07b9ad94a76dc

Note: untested, quickly whipped up in ~5 minutes
