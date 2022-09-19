From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.protonvpn-nm-lib: 3.12.0 -> 3.13.0
Date: Mon, 19 Sep 2022 07:40:00 +0000
Message-ID: <191761.c1250674807@nixpkgs.nixlore.dev>
In-Reply-To: <191761@nixpkgs.nixlore.dev>
References: <191761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191761#issuecomment-1250674807
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WolfangAukang protonvpn-gui seems to be broken currently
```
    from ._cairo import *  # noqa: F401,F403
ModuleNotFoundError: No module named 'cairo._cairo'
```
Hope this gets fixed in https://github.com/NixOS/nixpkgs/pull/191318
I guess your connection issue is not relared to this issue?
