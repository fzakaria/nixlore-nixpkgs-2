From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20210127 -> 20210412, switch to meson
Date: Mon, 10 May 2021 12:52:05 +0000
Message-ID: <122086.c836661693@nixpkgs.nixlore.dev>
In-Reply-To: <122086@nixpkgs.nixlore.dev>
References: <122086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122086#issuecomment-836661693
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be due to the "-unstable-..." suffix in the gnome-shell version. This commit builds for me: https://github.com/chvp/nixpkgs/commit/63a2b6acfb5c204d5ff782948aee4b70bd2b0bc4

I haven't tested it yet though.
