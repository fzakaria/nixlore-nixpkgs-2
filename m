From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.11] Can't Compose Email in Evolution (WebKitGtk issue)
Date: Sun, 17 Apr 2022 02:27:21 +0000
Message-ID: <168645.c1100789804@nixpkgs.nixlore.dev>
In-Reply-To: <168645@nixpkgs.nixlore.dev>
References: <168645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168645#issuecomment-1100789804
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might also be the compositing issue again, could you try the fix from https://github.com/NixOS/nixpkgs/issues/32580#issuecomment-350877197, running it with `env WEBKIT_DISABLE_COMPOSITING_MODE=1 evolution`.
