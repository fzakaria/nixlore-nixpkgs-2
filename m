From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] gitea: startup script changes
Date: Sun, 08 Aug 2021 14:44:47 +0000
Message-ID: <133102.c894808220@nixpkgs.nixlore.dev>
In-Reply-To: <133102@nixpkgs.nixlore.dev>
References: <133102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133102#issuecomment-894808220
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you elaborate on the need to backport these ? Notably #129861 looks like a performance improvement only, so not obviously worth the risk backporting.

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes
