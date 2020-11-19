From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selinux: 2.9 -> 3.0
Date: Thu, 19 Nov 2020 09:27:40 +0000
Message-ID: <104087.c730244552@nixpkgs.nixlore.dev>
In-Reply-To: <104087@nixpkgs.nixlore.dev>
References: <104087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104087#issuecomment-730244552
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by cherry-picking this patch on top of nixpkgs-unstable (2deeb58f49480f468adca6b08291322de4dbce6b) on my desktop machine, with the exception of firefox (which failed to build but that's probably just due to resource exhaustion). I haven't tested any selinux features explicitly, but didn't notice problems either.
