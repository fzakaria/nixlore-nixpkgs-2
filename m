From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge: 1.3.1 -> 1.3.2, remove bundled clash cores
Date: Mon, 22 May 2023 14:11:39 +0000
Message-ID: <232373.c1557294554@nixpkgs.nixlore.dev>
In-Reply-To: <232373@nixpkgs.nixlore.dev>
References: <232373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232373#issuecomment-1557294554
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. `clash-meta tun` works as expected, and also `clash-premium tun` works fine with override:
```
clash-verge.override {
  clash = pkgs.clash-premium;
};
```
