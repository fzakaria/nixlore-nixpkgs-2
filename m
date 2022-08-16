From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-layer-shell: 0.6.0 -> 0.7.0
Date: Tue, 16 Aug 2022 22:57:41 +0000
Message-ID: <164975.r1074860326@nixpkgs.nixlore.dev>
In-Reply-To: <164975@nixpkgs.nixlore.dev>
References: <164975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164975#pullrequestreview-1074860326
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I still receive the warning:
```console
╰─λ ./avizo-service

** (avizo-service:141267): WARNING **: 19:55:45.846: gtk-layer-shell v0.7.0 may not work on GTK v3.24.34. If you experience crashes, check https://github.com/wmww/gtk-layer-shell/blob/master/compatibility.md
```

But according to the link this is expected, and the real "Highest GTK known to work" is the one we have right now.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
