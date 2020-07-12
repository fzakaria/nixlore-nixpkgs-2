From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/molly-brown: init
Date: Sun, 12 Jul 2020 21:00:43 +0000
Message-ID: <92220.c657274368@nixpkgs.nixlore.dev>
In-Reply-To: <92220@nixpkgs.nixlore.dev>
References: <92220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92220#issuecomment-657274368
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry the issue in using `DynamicUser` here is that you have a `logDir` option. If you hard-coded the logging directory to `/var/log/molly-brown` and create it with `systemd` via `LogsDirectory` then this wouldn't be an issue.
