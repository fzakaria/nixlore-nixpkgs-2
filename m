From: "tscholak" <tscholak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.4.1 -> 3.6.0
Date: Mon, 23 Nov 2020 20:06:05 +0000
Message-ID: <101628.c732396662@nixpkgs.nixlore.dev>
In-Reply-To: <101628@nixpkgs.nixlore.dev>
References: <101628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101628#issuecomment-732396662
X-GitHub-Login: tscholak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no, I haven't opened a new pr for that. I had to modify one `sed` call because it was otherwise destroying the `postinstall.sh` file, and I've tried to make it work on macOS, but so far without success.
