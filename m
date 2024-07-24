From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Hinted version of `noto-fonts`
Date: Wed, 24 Jul 2024 14:20:35 +0000
Message-ID: <247018.c2248114943@nixpkgs.nixlore.dev>
In-Reply-To: <247018@nixpkgs.nixlore.dev>
References: <247018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247018#issuecomment-2248114943
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last time I looked at this, Google was just using freetype's autohinting and you could achieve almost exactly the same rendering by messing with fontconfig a little. I guess if we aren't shipping the fontconfig properly then that's an issue to address.
