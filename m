From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: make kernel packages overridable
Date: Wed, 24 May 2023 10:50:34 +0000
Message-ID: <230498.c1560896323@nixpkgs.nixlore.dev>
In-Reply-To: <230498@nixpkgs.nixlore.dev>
References: <230498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230498#issuecomment-1560896323
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can attest that `linuxPackages_*.zfs*.override{,Attrs}` works flawlessly after this PR. `import`s is another story, but there are no reasons for it to not work.

If you need to override it inside a `linuxPackages_*`, it's an "extendable" attrset, so remember to use `.extend`.
