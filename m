From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Sun, 13 Nov 2022 12:42:05 +0000
Message-ID: <200914.c1312721968@nixpkgs.nixlore.dev>
In-Reply-To: <200914@nixpkgs.nixlore.dev>
References: <200914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200914#issuecomment-1312721968
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest to split this commit into two: the one updating version and hash, and the next updating the build system. After all, the thing still builds with waf.
