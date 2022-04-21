From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snes9x: init at 1.61
Date: Thu, 21 Apr 2022 08:14:37 +0000
Message-ID: <169366.c1104853373@nixpkgs.nixlore.dev>
In-Reply-To: <169366@nixpkgs.nixlore.dev>
References: <169366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169366#issuecomment-1104853373
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me, `snes9x` feels like a different package to `snes9x-gtk`, not really an option of it. Their functionality is different - for example, `unix` has functionality to save video/audio to disk while `gtk` doesn't. Opinions can vary however, as this is very borderline.

Yeah. I am more adding this to the current derivation since they use the exactly same source code and share some dependencies. But feature wise, they're completely different.
