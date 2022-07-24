From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmod: drop darwin support
Date: Sun, 24 Jul 2022 16:30:58 +0000
Message-ID: <182714.c1193352353@nixpkgs.nixlore.dev>
In-Reply-To: <182714@nixpkgs.nixlore.dev>
References: <182714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182714#issuecomment-1193352353
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch applies and builds on linux, but it's not enough to make it build on darwin :(: `clock_nanosleep()` is not a thing there. Switching to a draft.
