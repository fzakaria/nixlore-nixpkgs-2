From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Mon, 12 Sep 2022 18:39:03 +0000
Message-ID: <189977.c1244144636@nixpkgs.nixlore.dev>
In-Reply-To: <189977@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#issuecomment-1244144636
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re testing mpv, if it is not built with Swift it should spit out a warning:

```
[vo/gpu] opengl cocoa backend is deprecated, use vo=libmpv instead
```

It will also not be able to go into fullscreen mode when you press `f` (default shortcut).

This is probably not a thorough test of the functionality Swift adds to mpv but may be sufficient?
