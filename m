From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: set JDK for newer JetBrains Client versions
Date: Mon, 25 Sep 2023 19:44:05 +0000
Message-ID: <249699.c1734359628@nixpkgs.nixlore.dev>
In-Reply-To: <249699@nixpkgs.nixlore.dev>
References: <249699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249699#issuecomment-1734359628
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dritter are you connecting to a NixOS host? You'll need to register the IDE installation as a backend:

```bash
# On the remote server:
idea-ultimate-remote-dev-server registerBackendLocationForGateway
```

Then it typically appears in the menu inside Gateway.
