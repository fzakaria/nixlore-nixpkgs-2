From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clickhouse reduce verbosity
Date: Wed, 06 Dec 2023 19:16:50 +0000
Message-ID: <186667.c1843541820@nixpkgs.nixlore.dev>
In-Reply-To: <186667@nixpkgs.nixlore.dev>
References: <186667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186667#issuecomment-1843541820
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Default vendored Clickhouse configuration seem to set log level to warning by default.

just checking, is it chickhouse upstream default , or nixpkgs override since we have this
```
    substituteInPlace $out/etc/clickhouse-server/config.xml \
      --replace "<level>trace</level>" "<level>warning</level>"

```
