From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: init at 0.7.1
Date: Mon, 08 Nov 2021 16:10:48 +0000
Message-ID: <144012.c963312122@nixpkgs.nixlore.dev>
In-Reply-To: <144012@nixpkgs.nixlore.dev>
References: <144012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144012#issuecomment-963312122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 I don't know if we can manually select which tests to run but I know some of them require to connect to a running [NFD](https://github.com/named-data/nfd) and some other just are not being updated on the upstream.

Worst case we can always patch the test out.

> About the docs, aren't them built by the waf hook? If not how should I add a call to ./waf docs?

I don't know how the wafHook works.
