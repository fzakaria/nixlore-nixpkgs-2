From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-vkcapture: fix build against wayland
Date: Thu, 01 Sep 2022 11:39:33 +0000
Message-ID: <189127.r1093237270@nixpkgs.nixlore.dev>
In-Reply-To: <189127@nixpkgs.nixlore.dev>
References: <189127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189127#pullrequestreview-1093237270
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fixed to me:
```
info: [linux-vkcapture] plugin loaded successfully (version 1.2.0)
```

Before, it was failing with:
```
error: [linux-vkcapture] linux-vkcapture cannot run on non-EGL platforms
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
