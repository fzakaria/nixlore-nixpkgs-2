From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lieer: 1.1 -> 1.2
Date: Sun, 24 May 2020 15:42:14 +0000
Message-ID: <88683.c633249687@nixpkgs.nixlore.dev>
In-Reply-To: <88683@nixpkgs.nixlore.dev>
References: <88683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88683#issuecomment-633249687
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We prefer to fetch from git when tests are missing from the PyPI releases, but usually, PyPI is the more canonical location.

As lieer doesn't have tests, we don't need to worry about missing tests :see_no_evil: 

https://github.com/gauteh/lieer/pull/138 reads like PyPI should soon be always up to date on releases, but I'll ask back.
