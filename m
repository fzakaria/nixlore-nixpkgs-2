From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: 0.4.1 -> 0.5.1
Date: Sun, 26 Jun 2022 05:47:39 +0000
Message-ID: <178985.c1166423305@nixpkgs.nixlore.dev>
In-Reply-To: <178985@nixpkgs.nixlore.dev>
References: <178985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178985#issuecomment-1166423305
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way the missing gio-unix-2.0 dep has been re-added in 0.4.1 so maybe we can clean up the mesonFlags, just feel free to do that on the next bump :-)

Good spot!

I've removed that workaround in https://github.com/NixOS/nixpkgs/pull/179154
