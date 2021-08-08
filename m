From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] gitea: startup script changes
Date: Sun, 08 Aug 2021 15:01:29 +0000
Message-ID: <133102.c894810369@nixpkgs.nixlore.dev>
In-Reply-To: <133102@nixpkgs.nixlore.dev>
References: <133102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133102#issuecomment-894810369
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The performance difference I'm seeing is from hours to seconds. `systemctl start gitea` would routinely timeout before these changes.

Perhaps I've just hit a pathological case, but I'm running this on stable with no issues.

https://github.com/NixOS/nixpkgs/pull/129861 causes a breakage for new installations, which is fixed by https://github.com/NixOS/nixpkgs/pull/132882.
