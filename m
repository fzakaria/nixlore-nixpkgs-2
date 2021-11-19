From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Systemd coredump zstd, enable elfutils support for stack traces in coredump
Date: Fri, 19 Nov 2021 19:13:33 +0000
Message-ID: <146573.c974337823@nixpkgs.nixlore.dev>
In-Reply-To: <146573@nixpkgs.nixlore.dev>
References: <146573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146573#issuecomment-974337823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zstd compression reduces the size of the stack traces for my test form 3.0M to 1.4M.

stack traces are now generated like they are on Debian like systems.
