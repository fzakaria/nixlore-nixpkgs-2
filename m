From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Sun, 28 Aug 2022 08:27:35 +0000
Message-ID: <187507.c1229406389@nixpkgs.nixlore.dev>
In-Reply-To: <187507@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#issuecomment-1229406389
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why is it `programs.gamescope` and not `services.xserver.windowManager.gamescope`? The latter sounds fitting more to me, given it's a new choice for a session at login time.
