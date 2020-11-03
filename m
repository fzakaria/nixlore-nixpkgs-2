From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Tue, 03 Nov 2020 00:33:24 +0000
Message-ID: <99968.c720805120@nixpkgs.nixlore.dev>
In-Reply-To: <99968@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#issuecomment-720805120
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the MITSHIM is only needed because we imply `--unshare-ipc` from `--unshare-all` in buildFHSUserEnvBubblewrap.
Maybe instead, we should only unshare the other items
