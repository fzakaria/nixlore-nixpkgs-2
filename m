From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: fix env vars not being passed verbatim in job wrappers
Date: Sun, 23 Oct 2022 16:32:43 +0000
Message-ID: <179899.c1288149931@nixpkgs.nixlore.dev>
In-Reply-To: <179899@nixpkgs.nixlore.dev>
References: <179899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179899#issuecomment-1288149931
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`BORG_REMOTE_PATH` is evaluated via SSH in the remote context, so `$HOME` expands correctly.
