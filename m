From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.treq: fix aarch64-darwin
Date: Mon, 09 May 2022 19:09:21 +0000
Message-ID: <172117.c1121472221@nixpkgs.nixlore.dev>
In-Reply-To: <172117@nixpkgs.nixlore.dev>
References: <172117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172117#issuecomment-1121472221
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://foss.heptapod.net/pypy/cffi/-/issues/391

> I am guessing something is broken with libffi, because when I try to retrieve an https URL with treq inside an application code-signed with this option, I get a traceback as soon as it starts trying to talk to cffi-wrapped APIs:
