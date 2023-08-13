From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubo: default installation gives `null` `API` field instead of some unix domain socket
Date: Sun, 13 Aug 2023 12:24:56 +0000
Message-ID: <248447.c1676344683@nixpkgs.nixlore.dev>
In-Reply-To: <248447@nixpkgs.nixlore.dev>
References: <248447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248447#issuecomment-1676344683
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the problem. Maybe I just need to order the `ipfs.service` unit after the two socket units. I'll take a closer look in the following days when I have some more time.
