From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mu: 1.8.14 -> 1.10.3
Date: Sun, 02 Apr 2023 09:24:14 +0000
Message-ID: <223229.c1493277184@nixpkgs.nixlore.dev>
In-Reply-To: <223229@nixpkgs.nixlore.dev>
References: <223229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223229#issuecomment-1493277184
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that the VERSION of info manual is not correct.

Fixed this in my latest commit. In https://github.com/NixOS/nixpkgs/commit/0e1a1748f4ad the texinfo version was set to texinfo 4 to (apparently) fix the build, but this was never removed as time went on.
