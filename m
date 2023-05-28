From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: add environment config
Date: Sun, 28 May 2023 18:17:22 +0000
Message-ID: <234652.c1566218109@nixpkgs.nixlore.dev>
In-Reply-To: <234652@nixpkgs.nixlore.dev>
References: <234652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234652#issuecomment-1566218109
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just set `systemd.services.cage-tty1.environment` directly?  It doesn't feel like this extra option adds very much…
