From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: fix running VM with `QEMU_NET_OPTS`
Date: Wed, 06 Oct 2021 18:30:08 +0000
Message-ID: <140753.c936857177@nixpkgs.nixlore.dev>
In-Reply-To: <140753@nixpkgs.nixlore.dev>
References: <140753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140753#issuecomment-936857177
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thus would cause issues again if both `forwardingOptions` and `QEMU_NET_OPTS` is set, correct?
