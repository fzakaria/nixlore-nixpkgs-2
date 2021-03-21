From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] inspircd: init at 3.9.0
Date: Sun, 21 Mar 2021 10:59:42 +0000
Message-ID: <117073.c803554716@nixpkgs.nixlore.dev>
In-Reply-To: <117073@nixpkgs.nixlore.dev>
References: <117073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117073#issuecomment-803554716
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I start it with no arguments:

```
> result/bin/inspircd
InspIRCd - Internet Relay Chat Daemon
See /INFO for contributors & authors

ERROR: Cannot open config file: /nix/store/c7phjasbrr2g7p55w0ad5yyd0cmrj9sz-inspircd-3.9.0/etc/inspircd/inspircd.conf
Exiting...
```

Idk if we should leave it like that and expect users to always provide a config, probably for the best.
