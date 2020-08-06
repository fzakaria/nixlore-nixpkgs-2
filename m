From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Thu, 06 Aug 2020 08:34:25 +0000
Message-ID: <91084.c669792793@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#issuecomment-669792793
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another regression is that `extraCommands` no longer lets you create writable directories inside the image. This is one of the proposed scenarios when it was introduced here https://github.com/NixOS/nixpkgs/pull/52870

Having the `uid` and `gid` functionality would also be nice but I can understand that might cause some confusion and a better API would probably be better.
