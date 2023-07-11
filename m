From: "dufresnep" <dufresnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: boswars
Date: Tue, 11 Jul 2023 23:57:20 +0000
Message-ID: <241255.c1631656609@nixpkgs.nixlore.dev>
In-Reply-To: <241255@nixpkgs.nixlore.dev>
References: <241255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241255#issuecomment-1631656609
X-GitHub-Login: dufresnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From doc install.html:
```
libsdl liblua5.1 libtheora libogg libpng12 libsdl1.2 libvorbis libgl1-mesa

```

I think we could add some facultative: libtheora, libogg and libvorbis (they might not be used up to now, but could be used in future changes).

Actually, I took that doc from HEAD rather than latest released... also this wrongly stlil say libsdl1.2, where it have been changed to use libsdl2.
