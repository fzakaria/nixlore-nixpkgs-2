From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnvidia-container-1.0.6.drv fails to build: missing rpcgen
Date: Sat, 24 Oct 2020 15:38:32 +0000
Message-ID: <101517.c715942538@nixpkgs.nixlore.dev>
In-Reply-To: <101517@nixpkgs.nixlore.dev>
References: <101517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101517#issuecomment-715942538
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I was able to get a successful build of `nvidia-docker` by using a sort-of-gross patch to the `libnvidia-container` top-level `Makefile`.
