From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: fix env vars not being passed verbatim in job wrappers
Date: Sun, 23 Oct 2022 15:00:21 +0000
Message-ID: <179899.c1288132337@nixpkgs.nixlore.dev>
In-Reply-To: <179899@nixpkgs.nixlore.dev>
References: <179899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179899#issuecomment-1288132337
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a changelog entry.

Example: For cheap VPS nodes that only allow access to a $HOME directory, one would install borg in $HOME and set `BORG_REMOTE_PATH = "$HOME/path/to/bin/borg"`.
