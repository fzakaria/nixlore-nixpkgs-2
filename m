From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: set withTpm2Tss and withUserDb to true on musl
Date: Tue, 13 Sep 2022 09:31:15 +0000
Message-ID: <191030.c1245146254@nixpkgs.nixlore.dev>
In-Reply-To: <191030@nixpkgs.nixlore.dev>
References: <191030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191030#issuecomment-1245146254
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should `withUtmp` be set to false if building for musl?

It should be, because musl doesn't implement utmp.  It looks like that's what https://github.com/NixOS/nixpkgs/pull/191032 does?
