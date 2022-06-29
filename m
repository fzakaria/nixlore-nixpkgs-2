From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] go,goBuildModules: bump default go version to 1.18
Date: Wed, 29 Jun 2022 22:32:57 +0000
Message-ID: <179622.c1170560181@nixpkgs.nixlore.dev>
In-Reply-To: <179622@nixpkgs.nixlore.dev>
References: <179622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179622#issuecomment-1170560181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken on target branch:
- cod
- python310Packages.ipfshttpclient
- duplicacy (does not use go.mod and buildGoPackage has outdated hashes, not going to fix)
- envoy

---

all failed packages in the upcomming nixpkgs-review post I double checked if they where really broken, pinned them to go 1.17 or for unrelated or already broken packages ignored them. I also ignored everything cuda related because the source download (>2GB) is always failing for me.
