From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/portals: point $XDG_DESKTOP_PORTAL_DIR at the current system
Date: Mon, 10 Oct 2022 19:16:13 +0000
Message-ID: <186857.c1273714724@nixpkgs.nixlore.dev>
In-Reply-To: <186857@nixpkgs.nixlore.dev>
References: <186857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186857#issuecomment-1273714724
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I integrated @kira-bruneau's feedback. However, it does not seem like the portal services are getting restarted, despite `restartIfChanged`. Is there something else you need to set for user services for the activation script to restart them?
