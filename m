From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prismlauncher: add withWaylandGLFW override
Date: Tue, 02 Jan 2024 22:28:21 +0000
Message-ID: <259122.c1874641710@nixpkgs.nixlore.dev>
In-Reply-To: <259122@nixpkgs.nixlore.dev>
References: <259122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259122#issuecomment-1874641710
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `makeBinaryWrapper`is preferred over `makeWrapper`

variable exapnsion isn't supported by `makeBinaryWrapper`, which is required here - see [this](https://github.com/NixOS/nixpkgs/issues/172583) issue
