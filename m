From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: 0.226 -> 0.237
Date: Sun, 21 Nov 2021 03:02:28 +0000
Message-ID: <146831.c974747047@nixpkgs.nixlore.dev>
In-Reply-To: <146831@nixpkgs.nixlore.dev>
References: <146831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146831#issuecomment-974747047
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: pulseaudio, it looks like support was added in https://github.com/mamedev/mame/commit/9c8b72a5febb9c1e1a038a0105c5e35f4bc49a0d, but it was made optional again in https://github.com/mamedev/mame/commit/52615c0aca4aa80cdb6c7f54645100766c6043fd. We build most applications with pulse support in nixpkgs anyway so it makes sense to add it as a new dependency IMO :+1:
