From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] prometheus: 2.30.3 -> 2.33.3
Date: Sun, 20 Feb 2022 18:06:18 +0000
Message-ID: <156078.c1046291378@nixpkgs.nixlore.dev>
In-Reply-To: <156078@nixpkgs.nixlore.dev>
References: <156078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156078#issuecomment-1046291378
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, updated.

- Prometheus 2.33.3, which is the latest upstream
- Should now (hopefully) not attempt to IFD
- More and more consistent comments to describe all the horrible fuckery required
- Added a patch to workaround upstream JS dependency breakage
