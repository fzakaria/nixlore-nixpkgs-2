From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: build with wayland support tools
Date: Thu, 22 Apr 2021 09:25:15 +0000
Message-ID: <117656.c824685044@nixpkgs.nixlore.dev>
In-Reply-To: <117656@nixpkgs.nixlore.dev>
References: <117656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117656#issuecomment-824685044
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"This is the wayland equivalent of `xev` on X11." <- Is there a source for this? I haven't compared the two but IIRC `interactive-wayland` will/should at least only print keyboard related events. https://git.sr.ht/~sircmpwn/wev (also in Nixpkgs) should be the Wayland equivalent of xev.
