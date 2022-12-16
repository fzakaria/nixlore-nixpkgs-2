From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia_18: use more bundle libraries to avoid failing version checks
Date: Fri, 16 Dec 2022 02:05:15 +0000
Message-ID: <206327.c1354076477@nixpkgs.nixlore.dev>
In-Reply-To: <206327@nixpkgs.nixlore.dev>
References: <206327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206327#issuecomment-1354076477
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed an additional issue when testing these changes: the current julia binary built on hydra complains about `Unable to find compatible target in system image` when running on my system, I would try setting JULIA_CPU_TARGET to build a more generic sysimage.
