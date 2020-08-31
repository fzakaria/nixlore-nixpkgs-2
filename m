From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox "restart required"; "Sorry. We just need to do one small thing to keep going."
Date: Mon, 31 Aug 2020 01:23:45 +0000
Message-ID: <96708.c683504476@nixpkgs.nixlore.dev>
In-Reply-To: <96708@nixpkgs.nixlore.dev>
References: <96708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96708#issuecomment-683504476
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On other distros, I get this notification when I update firefox in the system package manager, while firefox is running. This overwrites the firefox binary, so when I open a new tab and it tries to spawn a new process, the executable to do so is incompatible.

(Firefox's autoupdater keeps the old binary around until a restart, so this is only an issue on distro-managed firefox installs).

Does restarting fix the ability to open file:/// links?
