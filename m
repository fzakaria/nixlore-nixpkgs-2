From: "AkihiroSuda" <AkihiroSuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Wed, 24 Nov 2021 07:38:19 +0000
Message-ID: <122420.c977609043@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-977609043
X-GitHub-Login: AkihiroSuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For best performance, we should port `virtiofsd` and `-device vhost-user-fs-pci`, but that would be very complicated  and have to be another Merge Request. https://virtio-fs.gitlab.io/howto-qemu.html
