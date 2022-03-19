From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub - add ipv6 support
Date: Sat, 19 Mar 2022 10:59:42 +0000
Message-ID: <164713.c1072988715@nixpkgs.nixlore.dev>
In-Reply-To: <164713@nixpkgs.nixlore.dev>
References: <164713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164713#issuecomment-1072988715
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes I also use a reverse proxy with a Unix socket, but I use for authentication Oauth2, this does a HTTPS request to a remote server, where I run into issues.

OK I see now, this is necessary for seahub to communicate with your authorization server over ipv6 :ok_hand: .
Then can you please only add that option to seahub (`securityOptions` are applied to both services)?
