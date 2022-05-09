From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: add libintl dependency on darwin
Date: Mon, 09 May 2022 21:40:05 +0000
Message-ID: <172230.c1121609825@nixpkgs.nixlore.dev>
In-Reply-To: <172230@nixpkgs.nixlore.dev>
References: <172230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172230#issuecomment-1121609825
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I was looking at this earlier, I found the same issue building locally. After passing the `libintl` issue, the `dbus` issue appeared. Passing the `dbus` issue, other ones appeared. In my opinion, we should merge this since it seems necessary and does not make things worse, even though it does not fix the package on Darwin.
