From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smokeping: drop dangling fping6 suid swapper
Date: Tue, 21 Sep 2021 11:59:28 +0000
Message-ID: <138609.c923912603@nixpkgs.nixlore.dev>
In-Reply-To: <138609@nixpkgs.nixlore.dev>
References: <138609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138609#issuecomment-923912603
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as 7d8b303e3fd76ccf58cfe26348e889def3663546 isn't backported, nothing breaks on 21.05, as the check only was introduced recently.
