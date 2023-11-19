From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libation: init at 11.1.0
Date: Sun, 19 Nov 2023 21:53:57 +0000
Message-ID: <252999.c1817989341@nixpkgs.nixlore.dev>
In-Reply-To: <252999@nixpkgs.nixlore.dev>
References: <252999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252999#issuecomment-1817989341
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Runs fine, but the build seems to produce a bunch of dlls and dylibs on linux. Is this a feature that could be disabled?

It turns out there's some custom removing logic in the original bundling script:
https://github.com/rmcrackan/Libation/blob/1702130b01de6c08ec5bd3f4010d81e71c6397fe/Scripts/Bundle_Debian.sh#L56

I'll see what I can do about it
