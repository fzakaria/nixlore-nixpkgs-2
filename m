From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Systemd coredump zstd, enable elfutils support for stack traces in coredump
Date: Mon, 22 Nov 2021 08:38:47 +0000
Message-ID: <146573.c975275214@nixpkgs.nixlore.dev>
In-Reply-To: <146573@nixpkgs.nixlore.dev>
References: <146573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146573#issuecomment-975275214
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until very recently systemd was frequently crashing at stack trace generation time. Worth checking if nixos has a form of https://github.com/systemd/systemd/pull/20354 backported.
