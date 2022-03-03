From: "poita66" <poita66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virt-viewer: 9.0 -> 11; libgovirt: init at 0.3.8
Date: Thu, 03 Mar 2022 23:15:41 +0000
Message-ID: <160074.c1058638110@nixpkgs.nixlore.dev>
In-Reply-To: <160074@nixpkgs.nixlore.dev>
References: <160074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160074#issuecomment-1058638110
X-GitHub-Login: poita66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build on NixOS 21.11 with error:
```
subprojects/spice-common/meson.build:140:6: ERROR: Problem encountered: Python module pyparsing not found
```

@amarshall Is this an easy fix? The fact that it was building on my machine and not pulling it from cache.nixos.org suggests that hydra also failed to build it (if I understand hydra correctly)
