From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: allow system resolvconf implementation if available
Date: Mon, 22 Nov 2021 23:23:01 +0000
Message-ID: <139530.c976002364@nixpkgs.nixlore.dev>
In-Reply-To: <139530@nixpkgs.nixlore.dev>
References: <139530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139530#issuecomment-976002364
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the `wg-quick` service:
```
Nov 23 00:11:26 no wg-quick-wg42-start[5913]: [#] resolvconf -a wg42 -m 0 -x
Nov 23 00:11:26 no resolvconf[5915]: Failed to set DNS configuration: Unit dbus-org.freedesktop.resolve1.service not found.
```

Please revert.
