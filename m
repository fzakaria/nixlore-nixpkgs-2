From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: backport 9p-darwin to v6.2.0
Date: Wed, 09 Mar 2022 19:08:32 +0000
Message-ID: <162243.c1063263117@nixpkgs.nixlore.dev>
In-Reply-To: <162243@nixpkgs.nixlore.dev>
References: <162243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162243#issuecomment-1063263117
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@willcohen sorry to put you through another round of this, but could we apply the patches unconditionally?  It makes maintenance easier, because it means I'll notice e.g. patches that fail to apply immediately when updating from Linux.
