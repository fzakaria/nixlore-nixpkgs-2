From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes + podman/cri-o: dependency can not be built
Date: Fri, 09 Sep 2022 00:10:28 +0000
Message-ID: <130804.c1241355012@nixpkgs.nixlore.dev>
In-Reply-To: <130804@nixpkgs.nixlore.dev>
References: <130804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130804#issuecomment-1241355012
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stumbled with the same issue today with the latest stable (I've just bumped 22.05)

Disabling kubernetes solves the problem.

I'm on x86_64-linux
