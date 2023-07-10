From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fix linking login and swap tools to bin output
Date: Mon, 10 Jul 2023 14:39:55 +0000
Message-ID: <242647.c1629111738@nixpkgs.nixlore.dev>
In-Reply-To: <242647@nixpkgs.nixlore.dev>
References: <242647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242647#issuecomment-1629111738
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A really large rebuild (~85k for the two platforms combined).  But certainly we can't merge the [current staging-next iteration](https://github.com/NixOS/nixpkgs/pull/241951) in this broken state, and I suspect it would be hard to avoid rebuilding all `util-linux*`.
