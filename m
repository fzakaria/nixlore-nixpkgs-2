From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: use system electron
Date: Sat, 14 Oct 2023 06:53:01 +0000
Message-ID: <260995.c1762669432@nixpkgs.nixlore.dev>
In-Reply-To: <260995@nixpkgs.nixlore.dev>
References: <260995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260995#issuecomment-1762669432
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The app opens and the debug tools of chrome are automatically opened

I looked a bit into this, and it looks like it is because we are running `electron` instead of the packaged binary. Setting an environment variable fixed it.

> The app randomly crashes at startup

Yeah.. vscode also randomly crashes for me. I don't have a solution.
