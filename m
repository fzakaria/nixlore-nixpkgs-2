From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: 88.0.1 -> 89.0
Date: Mon, 31 May 2021 13:31:43 +0000
Message-ID: <125069.c851494443@nixpkgs.nixlore.dev>
In-Reply-To: <125069@nixpkgs.nixlore.dev>
References: <125069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125069#issuecomment-851494443
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's [quic](https://hacks.mozilla.org/2021/04/quic-and-http-3-support-now-in-firefox-nightly-and-beta/)! (I think)

Enabled `network.http.http3.enabled` and visited https://quic.rocks:4433/, but it uses HTTP/1.1. :man_shrugging: 


It is however sending this along:
```
Alt-Svc: h3=":4433"; ma=3600, h3-29=":4433"; ma=3600
```

But seems to work on https://cloudflare-quic.com/.
