From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems/platforms: remove TI_CPTS override
Date: Sat, 27 Feb 2021 22:05:59 +0000
Message-ID: <113212.c787194026@nixpkgs.nixlore.dev>
In-Reply-To: <113212@nixpkgs.nixlore.dev>
References: <113212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113212#issuecomment-787194026
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the problem I ran into will resolve itself in 5.11 with https://github.com/torvalds/linux/commit/8195fceca0316c36c87db25750a5c5db84ded4e7, but we might as well get rid of the override because it isn't needed anymore.
