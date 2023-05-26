From: "GrahamDennis" <GrahamDennis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: add option for named network interfaces
Date: Fri, 26 May 2023 00:31:24 +0000
Message-ID: <233350.c1563663292@nixpkgs.nixlore.dev>
In-Reply-To: <233350@nixpkgs.nixlore.dev>
References: <233350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233350#issuecomment-1563663292
X-GitHub-Login: GrahamDennis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of those failures seem related to this change. The x86_64 change is a timeout, and it looks like control never passed from the kernel to userspace (https://hydra.nixos.org/build/221399319/log). I think we are good.
I wasn't aware that NixPkgs has flaky tests... this must be very frustrating
