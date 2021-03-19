From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: grin-1.2.1: 2 advisories [7.5]
Date: Fri, 19 Mar 2021 21:17:07 +0000
Message-ID: <90818.c803138803@nixpkgs.nixlore.dev>
In-Reply-To: <90818@nixpkgs.nixlore.dev>
References: <90818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90818#issuecomment-803138803
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

False positive due to name collision:
  * `grin` in `nixpkgs` is a grep-find-like tool written in Python2;
  * CVE relates to https://github.com/mimblewimble/grin , an implementation of some (blockchain?) protocol.
