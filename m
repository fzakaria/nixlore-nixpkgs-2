From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: add libintl dependency on darwin
Date: Mon, 09 May 2022 21:42:08 +0000
Message-ID: <172230.c1121611403@nixpkgs.nixlore.dev>
In-Reply-To: <172230@nixpkgs.nixlore.dev>
References: <172230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172230#issuecomment-1121611403
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I was looking at this earlier, I found the same issue building locally. After passing the `libintl` issue, the `dbus` issue appeared. Passing the `dbus` issue, other ones appeared. In my opinion, we should merge this since it seems necessary and does not make things worse, even though it does not fix the package on Darwin.

One thing that I found strange is that `dbus` shouldn't be used in macOS AFAIK (it is a Linux specific thing).

I am trying to do an investigation in my local machine right now. Don't think it is worth merging it in the current state.
