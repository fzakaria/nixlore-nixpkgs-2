From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/portals: point $XDG_DESKTOP_PORTAL_DIR at the current system
Date: Mon, 10 Oct 2022 22:06:19 +0000
Message-ID: <186857.c1273858701@nixpkgs.nixlore.dev>
In-Reply-To: <186857@nixpkgs.nixlore.dev>
References: <186857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186857#issuecomment-1273858701
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, problem is not that the xdg-desktop-portal service isn't being restarted, it's that the individual portals' services aren't started or stopped.
