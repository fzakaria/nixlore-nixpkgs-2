From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] Backport ZFS update in preparation for 5.10 bump
Date: Sun, 10 Jan 2021 19:59:17 +0000
Message-ID: <108944.c757534511@nixpkgs.nixlore.dev>
In-Reply-To: <108944@nixpkgs.nixlore.dev>
References: <108944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108944#issuecomment-757534511
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you merge your kernel bump locally too? The zfsStable it (erroneously) uses is still compatible with the current _latest = 5.9.

Does the test use 0.8.6 or 2.0.1 on your machine? (grep the log, ZFS prints its version)
