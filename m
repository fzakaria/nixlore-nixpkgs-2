From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [Backport release-23.05] treewide: unpin go
Date: Fri, 02 Jun 2023 10:08:47 +0000
Message-ID: <235550.c1573485296@nixpkgs.nixlore.dev>
In-Reply-To: <235550@nixpkgs.nixlore.dev>
References: <235550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235550#issuecomment-1573485296
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i guess cloudflared `version = "2023.5.1";` also needs to be backported, or just drop `cloudflared: unpin go` commit....
