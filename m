From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.servefile: init at 0.5.3
Date: Sun, 10 Apr 2022 20:13:03 +0000
Message-ID: <147307.c1094360555@nixpkgs.nixlore.dev>
In-Reply-To: <147307@nixpkgs.nixlore.dev>
References: <147307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147307#issuecomment-1094360555
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried adding `inetutils` (provides ifconfig) and `iproute2` (provides ip), but it's still failing on the same tests.

EDIT: also adding gnused and gnugrep doesn't work either.
