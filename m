From: "brhoades" <brhoades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/k3s: dns not working (reply from unexpected source)
Date: Thu, 22 Oct 2020 23:35:07 +0000
Message-ID: <98766.c714818617@nixpkgs.nixlore.dev>
In-Reply-To: <98766@nixpkgs.nixlore.dev>
References: <98766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98766#issuecomment-714818617
X-GitHub-Login: brhoades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that 1 is a resolution to the issue described here. I ran into this a couple of weeks ago when building out a multinode k3s cluster.

Ultimately, I also had no networking between pods across nodes with `vxlan` and the `host-gw` flannel backends which led me to scrap my cluster. I also saw the module error in 3 and wonder if this was my original issue.
