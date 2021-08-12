From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: unmark as broken on darwin
Date: Thu, 12 Aug 2021 01:43:37 +0000
Message-ID: <133535.c897281608@nixpkgs.nixlore.dev>
In-Reply-To: <133535@nixpkgs.nixlore.dev>
References: <133535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133535#issuecomment-897281608
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pretty sure their overlay just sets `meta.broken = false`.

`meta = lib.filterAttrs (n: _v: n != "broken") meta;`, but yeah, same difference
