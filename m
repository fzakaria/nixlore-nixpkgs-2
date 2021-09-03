From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvirt: 7.0.0 -> 7.7.0
Date: Fri, 03 Sep 2021 19:14:50 +0000
Message-ID: <130805.c912755065@nixpkgs.nixlore.dev>
In-Reply-To: <130805@nixpkgs.nixlore.dev>
References: <130805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130805#issuecomment-912755065
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What still needs to be done to get this merged?
> I had a problem with libvirt 7.0.0, where it would pass deprecated command line options to qemu, leading to an error when starting a VM. Updating libvirt fixed that.

The PR of @max-privatevoid's needs to be merged first, then we will be able to build `nixopsUnstable`.
