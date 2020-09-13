From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rpi: 4.19.118 -> 5.4.61
Date: Sun, 13 Sep 2020 20:03:27 +0000
Message-ID: <97732.c691718111@nixpkgs.nixlore.dev>
In-Reply-To: <97732@nixpkgs.nixlore.dev>
References: <97732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97732#issuecomment-691718111
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got Linux 5.4.51 and 5.4.61 working without the issue above on my Pi 4 by stubbing out the code that didn't compile with a little patch (since I didn't know how to do it otherwise yet). I didn't test this with u-boot though.
