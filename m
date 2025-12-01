From: "luvcie" <luvcie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch several Zachtronics games.
Date: Mon, 01 Dec 2025 21:37:32 +0000
Message-ID: <93205.c3599023553@nixpkgs.nixlore.dev>
In-Reply-To: <93205@nixpkgs.nixlore.dev>
References: <93205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93205#issuecomment-3599023553
X-GitHub-Login: luvcie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I made it work. (Nixos Wayland)

All I had to do was put this launch option on steam:
`SDL_VIDEODRIVER=x11 %command%`
