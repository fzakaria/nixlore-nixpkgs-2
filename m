From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: support running Linux 5.17 on aarch64-darwin
Date: Tue, 22 Mar 2022 12:13:09 +0000
Message-ID: <164908.c1075099982@nixpkgs.nixlore.dev>
In-Reply-To: <164908@nixpkgs.nixlore.dev>
References: <164908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164908#issuecomment-1075099982
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just have two separate `fetchpatch`es.  e.g. all the stuff for virtfs in Darwin was actually one huge series upstream, but we've broken it out into separate `fetchpatch`es here.
