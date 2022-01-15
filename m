From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maubot: init at 0.4.1
Date: Sat, 15 Jan 2022 13:59:25 +0000
Message-ID: <154261.c1013687096@nixpkgs.nixlore.dev>
In-Reply-To: <154261@nixpkgs.nixlore.dev>
References: <154261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154261#issuecomment-1013687096
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a detail I haven't accounted for. Maubot ships with both a CLI tool for managing the bot via a CLI, and a Python module which implements the actual bot functionality. There isn't a binary to run the bot, only a Python module to run via `python -m maubot`. How would I go about packaging that?
