From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Libsystem: Replace cpio with copyHierarchy
Date: Mon, 25 Apr 2022 18:48:55 +0000
Message-ID: <162255.c1108919247@nixpkgs.nixlore.dev>
In-Reply-To: <162255@nixpkgs.nixlore.dev>
References: <162255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162255#issuecomment-1108919247
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased again, with a [new evaluation](https://hydra.nixos.org/eval/1757981?compare=1756439), the most common failures seemed to be because of `asgiref` and upstream has a patch that has made it to master and staging already.
