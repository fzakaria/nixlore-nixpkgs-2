From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Tube archivist
Date: Fri, 21 Feb 2025 13:23:21 +0000
Message-ID: <248397.c2674545012@nixpkgs.nixlore.dev>
In-Reply-To: <248397@nixpkgs.nixlore.dev>
References: <248397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248397#issuecomment-2674545012
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One blocker for a tubearchivist module on nixos was it wants Redis with RedisJSON. I don't believe we provide redis modules in nixpkgs right now.

v0.5.0 which is coming (subject to change) doesn't depend on RedisJSON.
https://gist.github.com/bbilly1/7b6abc52ab689f56671bf9011879379a

---

personally I'm running tubearchivist, upstream redis, and the tubearchivist-es image for elastic via `virtualisation.oci-containers.containers` (with podman as the backend)
Had some networking and user permissions hoops to jump through but running fine so far :)
