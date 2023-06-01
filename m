From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libguestfs: 1.40.2 -> 1.44.1
Date: Thu, 01 Jun 2023 18:31:31 +0000
Message-ID: <135900.c1572581742@nixpkgs.nixlore.dev>
In-Reply-To: <135900@nixpkgs.nixlore.dev>
References: <135900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135900#issuecomment-1572581742
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, this upgrade effectively removed `virt-v2v, virt-p2v and the boot analysis tools`, because upstream factored those out to separate repos since libguestfs-1.42.1, ref https://www.libguestfs.org/guestfs-release-notes-1.42.1.html.

WIP PR to bring back `virt-v2v`: https://github.com/NixOS/nixpkgs/pull/235432
