From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: add libintl dependency on darwin
Date: Mon, 09 May 2022 21:59:08 +0000
Message-ID: <172230.c1121626083@nixpkgs.nixlore.dev>
In-Reply-To: <172230@nixpkgs.nixlore.dev>
References: <172230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172230#issuecomment-1121626083
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One thing that I found strange is that `dbus` shouldn't be used in macOS AFAIK (it is a Linux specific thing).
> > I am trying to do an investigation in my local machine right now. Don't think it is worth merging it in the current state.
> 
> Sounds good! Let me know if I can help. I (only) have an M1 machine.

Now it starts to build, but it fails during compilation. I think this may be related to the compiler maybe, or something else.
