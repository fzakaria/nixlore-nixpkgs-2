From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: ShellCheck trivial builder output
Date: Thu, 16 Jun 2022 01:58:20 +0000
Message-ID: <149934.c1157147204@nixpkgs.nixlore.dev>
In-Reply-To: <149934@nixpkgs.nixlore.dev>
References: <149934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149934#issuecomment-1157147204
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks reasonable, but I highly doubt that it will just work. `shellcheck(1)` doesn't understand that `$out` without quotes is okay, and I expect that to be used quite a bit.
