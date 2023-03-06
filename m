From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tor-browser] Proxy server refusing connections
Date: Mon, 06 Mar 2023 13:52:18 +0000
Message-ID: <219750.c1456174643@nixpkgs.nixlore.dev>
In-Reply-To: <219750@nixpkgs.nixlore.dev>
References: <219750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219750#issuecomment-1456174643
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to avoid ambiguities, did you set `network.proxy.socks` to `file:///run/user/1000/Tor/socks.socket` (with **socks.socket** file name part)?

That did it! I missed that you should specify the `socks.socket` file in the path.

```console
$ echo $XDG_SESSION_TYPE
x11
```
I'm using AwesomeWM.
