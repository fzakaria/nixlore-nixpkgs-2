From: "Skallwar" <Skallwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: fix cross
Date: Thu, 16 Feb 2023 08:53:39 +0000
Message-ID: <216596.c1432729104@nixpkgs.nixlore.dev>
In-Reply-To: <216596@nixpkgs.nixlore.dev>
References: <216596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216596#issuecomment-1432729104
X-GitHub-Login: Skallwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we can safely assume that the freshly built binary is executable

That's what I assumed but:
- Permission looked good (executable)
- Readelf confirmed that the binary was x86 and not aarch64
- Owner and group same as every other file in the folder (used ls -lah)
But still I got a permission denied.

Anyway, if it works for you then I guess I'm happy :D

I noticed the use of parenthesis. What does it means ?
