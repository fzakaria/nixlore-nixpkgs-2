From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pillow: 8.1.1 -> 8.1.2
Date: Mon, 29 Mar 2021 19:47:50 +0000
Message-ID: <117962.c809664429@nixpkgs.nixlore.dev>
In-Reply-To: <117962@nixpkgs.nixlore.dev>
References: <117962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117962#issuecomment-809664429
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is an exhaustion of memory DOS in the BLP (CVE-2021-27921), ICNS (CVE-2021-27922) and ICO (CVE-2021-27923) container formats where Pillow did not properly check the reported size of the contained image. These images could cause arbitrarily large memory allocations. This was reported by Jiayi Lin, Luke Shaffer, Xinran Xie, and Akshay Ajayan of Arizona State University.

https://pillow.readthedocs.io/en/stable/releasenotes/8.1.2.html
