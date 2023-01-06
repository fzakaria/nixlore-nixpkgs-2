From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pypy{27,38,39}: 7.3.9 -> 7.3.11
Date: Fri, 06 Jan 2023 12:02:45 +0000
Message-ID: <209100.c1373544358@nixpkgs.nixlore.dev>
In-Reply-To: <209100@nixpkgs.nixlore.dev>
References: <209100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209100#issuecomment-1373544358
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched to `autoPatchelfHook` in `pypy*_prebuilt` since it reduces the code size and also it detected the missing `gdbm` dependency.
