From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] SDL_compat: init at 1.2.52
Date: Tue, 10 May 2022 17:47:06 +0000
Message-ID: <172299.c1122692794@nixpkgs.nixlore.dev>
In-Reply-To: <172299@nixpkgs.nixlore.dev>
References: <172299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172299#issuecomment-1122692794
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Come to think of it, I think we should get everything merged except for the `SDL = SDL_compat;` part. Those changes don’t cause any breakage and we can
separately go through each package.
