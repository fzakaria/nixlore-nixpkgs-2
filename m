From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxgw-{wenkai{,-tc,-screen},neoxihei}: remove to be replaced by lxgw-fonts
Date: Sun, 22 Feb 2026 21:57:32 +0000
Message-ID: <471872.c3941783443@nixpkgs.nixlore.dev>
In-Reply-To: <471872@nixpkgs.nixlore.dev>
References: <471872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471872#issuecomment-3941783443
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260222215732.lMTrdbqKA-0IfjaCjF8BwEglVo44TCz1Kjt3WY-QeR8@z>

> Whether to put a package under `by-name` directory is not determined by whether it produces executable(s).

The main problem is that we cannot make a derivation for lxgw-fonts itself, which is required by a by-name package. A failure ci can be found at https://github.com/NixOS/nixpkgs/actions/runs/22269278700/job/64420914401
