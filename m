From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: unity account signup fails when firewall is enabled
Date: Tue, 13 Jun 2023 21:05:30 +0000
Message-ID: <223127.c1590026497@nixpkgs.nixlore.dev>
In-Reply-To: <223127@nixpkgs.nixlore.dev>
References: <223127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223127#issuecomment-1590026497
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes I forgot about that, I'll make a quick PR to move `xdg-utils` to `targetPkgs` anyway since it seems like that also should change, but `xdgOpenUsePortal` might be the overall correct solution to this issue.

Regarding the protocol one, you have to install the package to your system instead of running it in an ephemeral shell. There's no way for your system to recognize the protocol is registered unless you actually install the program.
