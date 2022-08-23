From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pulseaudioFull: fix wrapGApp wrapping, fix vm tests
Date: Tue, 23 Aug 2022 18:17:59 +0000
Message-ID: <180976.c1224532659@nixpkgs.nixlore.dev>
In-Reply-To: <180976@nixpkgs.nixlore.dev>
References: <180976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180976#issuecomment-1224532659
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want to backport this to 22.05? I suggest doing so as long as a backport just works, as breaking pactl is a regression introduced into the original 22.05 release and thus worthy fixing.
