From: "YHNdnzj" <YHNdnzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: suggest using `--runtime` on `systemctl edit`
Date: Wed, 27 Sep 2023 14:37:04 +0000
Message-ID: <252766.c1737533076@nixpkgs.nixlore.dev>
In-Reply-To: <252766@nixpkgs.nixlore.dev>
References: <252766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252766#issuecomment-1737533076
X-GitHub-Login: YHNdnzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, if people accidentally choose a drop-in name that is used in `/etc/`,  they would experience the same precedence issue, which I would consider quite surprising.
