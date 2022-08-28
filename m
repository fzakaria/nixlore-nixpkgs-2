From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Sun, 28 Aug 2022 10:42:16 +0000
Message-ID: <187507.c1229430047@nixpkgs.nixlore.dev>
In-Reply-To: <187507@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#issuecomment-1229430047
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using sddm, when I log in with my user and the Steam (wayland) session, the display-manager service is restarting instantly.

Do you know how I could find useful debug information? `journalctl -u display-manager.service` contains a lot of lines and I can't find anything significant wrt gamescope (I suppose it crashes) at login
