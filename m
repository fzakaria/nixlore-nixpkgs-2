From: "rossabaker" <rossabaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rancher Desktop : Provides container management and Kubernetes on the desktop.
Date: Tue, 30 Jan 2024 22:03:41 +0000
Message-ID: <196440.c1917972160@nixpkgs.nixlore.dev>
In-Reply-To: <196440@nixpkgs.nixlore.dev>
References: <196440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196440#issuecomment-1917972160
X-GitHub-Login: rossabaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `phases` was the missing piece.  [This package](https://paste.rossabaker.com/ross/e0249110db3c4292a280bed7ae88f1df/rev/89f1eaf20af2e479144b05e38f8d09e295897034) is working for me on an M1.  I'm not yet sure how to do it without shelling out to hdiutil, and haven't even begun to consider a proper source build, but hopefully this is useful to someone.
