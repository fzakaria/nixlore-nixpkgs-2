From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.7 -> 1.8
Date: Mon, 26 Dec 2022 21:40:37 +0000
Message-ID: <203221.r1230235613@nixpkgs.nixlore.dev>
In-Reply-To: <203221@nixpkgs.nixlore.dev>
References: <203221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203221#pullrequestreview-1230235613
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me without the cap_sys, tested on a nixpgs-unstable cherry-picked live system:
```console
╰─λ sway --version
sway version 1.8
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
