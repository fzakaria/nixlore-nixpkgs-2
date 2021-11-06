From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: replace password with passwordFile option
Date: Sat, 06 Nov 2021 15:12:41 +0000
Message-ID: <143705.c962465641@nixpkgs.nixlore.dev>
In-Reply-To: <143705@nixpkgs.nixlore.dev>
References: <143705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143705#issuecomment-962465641
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So this PR doesn't actually improve things... yet!

This is actually a regression, since previously a privileged `ExecStartPre` was used via `"!"`
